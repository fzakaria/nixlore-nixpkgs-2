From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cfdyndns: file containing CLOUDFLARE_APIKEY envvar only readable with root permission
Date: Wed, 23 Dec 2020 19:30:55 +0000
Message-ID: <107487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107487
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The path provided in `services.cfdyndns.apikeyFile`  for this service has to be readable by the `cfdyndns` user. If the file (e.g. `/secrets/cloudflare_token` is only readable by root, the service fails to start with a permissions error.

The generated `cfdyndns-start` script is triggered by systemd using the configured user for the service and will fail on:

```bash
export CLOUDFLARE_APIKEY="$(cat '/secrets/cloudflare_token')"
```

It might not always be possible to set the permissions of the file, e.g. if `/secrets` is a folder created by the deployment process that should not be readable by any other users than root.

**Solution**: To solve this, the script could be replaced by a systemd `ExecStart` directive with a leading `+` so that will be done as root, but the service itself will run as the `cfdyndns` user. Also, this would make the script unnessesary.

Something like this:
```nix
 config = mkIf cfg.enable {
    systemd.services.cfdyndns = {
      description = "CloudFlare Dynamic DNS Client";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];
      startAt = "5 minutes";
      serviceConfig = {
        Type = "simple";
        preStart = "+$(cat ${escapeShellArg cfg.apikeyFile})";
        User = config.ids.uids.cfdyndns;
        Group = config.ids.gids.cfdyndns;
      };
      environment = {
        CLOUDFLARE_EMAIL="${cfg.email}";
        CLOUDFLARE_RECORDS="${concatStringsSep "," cfg.records}";
      };
      script = ''${pkgs.cfdyndns}/bin/cfdyndns'';
    };
```
**To Reproduce**
Steps to reproduce the behavior:
1. Use a file as `apiKey` option, that is only readable as root
2. Start service


**Notify maintainers**
@colemickens 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 21.03.20201209.e9158ec (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107487
