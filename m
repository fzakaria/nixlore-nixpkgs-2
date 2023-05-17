From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Wed, 17 May 2023 22:19:33 +0000
Message-ID: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting up TLS certificates for multiple domains via the `security.acme` module, their generation might run concurrently at the same time. With a high number of certificates, this can cause a high load on the system, potentially even rendering it unresponsive.
While the renewal service run activation timers being spread out over time prevents this load concurrency, the issue appears when the services are simultaneously activated by a system switch. This is the case when generating them initially, and also when parameters of the certs or their services are modified enough to make the NixOS switch logic consider the services to require a re-activation.
For this to happen, all the certificates need to be linked to the same acme registry account (commonly: letsencrypt account), see the analysis further below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a large number of acme certificates, see example config below.
2. open a `journalctl -f` and (h)top to observe system behavious
3. `nixos-rebuild switch`
4. observation 1: First, only one of the certificates is generated.
5. observation 2: Once that generation process has finished, all other remaining certificates are generated concurrently. This can increase system load.
6. To reset the certificates and generate all of them again, you can do:
  - `systemctl clean --all --what=state "acme-domain*.test.fcio.net.service"`
  - `systemctl stop --all acme-finished*.target`
  - `systemctl start --all acme-finished*.target`
example config
```nix
{
# /var/lib/acme/.challenges must be writable by the ACME user
# and readable by the Nginx user. The easiest way to achieve
# this is to add the Nginx user to the ACME group.
users.users.nginx.extraGroups = [ "acme" ];

flyingcircus.services.nginx = {
  enable = true;
  virtualHosts = {
    "domain1.test.fcio.net" = {
      # Catchall vhost, will redirect users to HTTPS for all vhosts
      serverAliases = [ "*.test.fcio.net" ];
      locations."/.well-known/acme-challenge" = {
        root = "/var/lib/acme/.challenges";
      };
      locations."/" = {
        return = "301 https://$host$request_uri";
      };
    };
  };
};

security.acme.certs =
  let certdata = {
          webroot = "/var/lib/acme/.challenges";
          # Ensure that the web server you use can read the generated certs
          # Take a look at the group option for the web server you choose.
          group = "nginx";
          # Since we have a wildcard vhost to handle port 80,
          # we can generate certs for anything!
          # Just make sure your DNS resolves them.
          # Use staging ACME verification server
          server = "https://acme-staging-v02.api.letsencrypt.org/directory";
  };
  in {
  "domain1.test.fcio.net" = certdata;
  "domain2.test.fcio.net" = certdata;
  "domain3.test.fcio.net" = certdata;
  "domain4.test.fcio.net" = certdata;
  "domain5.test.fcio.net" = certdata;
  "domain6.test.fcio.net" = certdata;
  "domain7.test.fcio.net" = certdata;
  "domain8.test.fcio.net" = certdata;
  "domain9.test.fcio.net" = certdata;
  "domain10.test.fcio.net" = certdata;
  "domain11.test.fcio.net" = certdata;
  "domain12.test.fcio.net" = certdata;
};
security.acme.acceptTerms = true;
security.acme.defaults.email = "admin@example.com";
}
```
### Expected behavior
The concurrency of certificate generation shall be limited to a certain number of parallel runs, possibly configurable.

### Analysis

The reason for the behaviour described above has been introduced in PR #106857:
All the services for generating a particular domain cert depend on a target for the account:
```command
# systemctl -l cat acme-account-<hash>.target | cat
# /etc/systemd/system/acme-account-<hash>.target
[Unit]
After=acme-domain1.test.fcio.net.service
Before=acme-domain10.test.fcio.net.service acme-domain11.test.fcio.net.service acme-domain12.test.fcio.net.service acme-domain2.test.fcio.net.service acme-domain3.test.fcio.net.service acme-domain4.test.fcio.net.service acme-domain5.test.fcio.net.service acme-domain6.test.fcio.net.service acme-domain7.test.fcio.net.service acme-domain8.test.fcio.net.service acme-domain9.test.fcio.net.service
Requires=acme-domain1.test.fcio.net.service
```
So the first domain script is run alone, but afterwards all the other services are runnable and thus executed at the same time by systemd.
The individual services are activated by a `wantedBy` relationship to `multi-user.target`, as well as through their domain-specific `acme-finished-<domain>.target` that has a `wantedBy´ towards `default.target`.

### Notify maintainers

@NixOS/acme
@aanderse @flokli @andrew-d @arianvp @m1cr0man @emilazy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

disclaimer: This issue has been investigated and reproduced on our flyingcircusio/fc-nixos platform which differs in a few details, but I am rather certain I've identified the general problem being in nixpkgs.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.109, NixOS, 22.11 (Raccoon), 22.11.2560.5eed30dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232505
