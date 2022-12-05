From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscale: services.tailscale.loginServer && services.tailscale.preAuthKey && systemd.services.tailscale-autoconnect
Date: Mon, 05 Dec 2022 10:25:43 +0000
Message-ID: <204622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204622
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The goal is to improve operability between `services.tailscale.*` and `services.headscale.*`

**Metadata**

Opening up GitHub issue for discussion about adjusting `services.tailscale` to enable

1. Defining a custom preAuthKey (it is excepted someone would configure ACLs to deny by default any freshly provisioned servers with this key)
2. Definition a custom control plane (ie. allow someone to wire `services.tailscale` into `services.headscale`
3. Shipping a systemd unit for one-shot activation of 1) and 2)
4. Potentially shipping `extraUpFlags` 👇 for usage with `systemd.services.tailscale-autoconnect`

```
    extraUpFlags = mkOption {
        type = types.listOf types.str;
        description = lib.mdDoc "Extra flags passed to the Tailscale up command.";
        example = literalExpression ''[ "--exit-node" "exitnode.example.com" ]'';
        default = [];
    };
```

Proposed API something like this but no strong feelings, I'm after the outcome here...

```
{ pkgs, config, lib, ... }:

let
  cfg = config.services.tailscale;

in
 {

  ###### interface

  options.services.tailscale = {
    loginServer = mkOption {
        type = types.str;
        default = "https://controlplane.tailscale.com";
        description = lib.mdDoc ''Base URL of the Tailscale (or Headscale) control server.'';
        example = literalExpression ''"https://controlplane.example.com"'';
    };

    preAuthKey = mkOption {
        type = types.str;
        default = "";
        description = lib.mdDoc ''Node pre-authentication key; if it begins with "file:", then it's a path to a file containing the authkey'';
        example = literalExpression ''"file://var/lib/tailscale/auth.key"'';
    };
  }

  ###### implementation


  config = mkIf config.services.tailscale.enable {

    environment.systemPackages = with pkgs; [ tailscale ];

    # create a oneshot job to authenticate to Tailscale
    systemd.services.tailscale-autoconnect = {
      description = "Automatic connection to Tailscale";

      # make sure tailscale is running before trying to connect to tailscale
      after = [ "network-pre.target" "tailscale.service" ];
      wants = [ "network-pre.target" "tailscale.service" ];
      wantedBy = [ "multi-user.target" ];

      # set this service as a oneshot job
      serviceConfig.Type = "oneshot";

      # have the job run this shell script
      script = with pkgs; ''
        # wait for tailscaled to settle
        sleep 2

        # check if we are already authenticated to tailscale
        status="$(${tailscale}/bin/tailscale status -json | ${jq}/bin/jq -r .BackendState)"
        if [ $status = "Running" ]; then # if so, then do nothing
          exit 0
        fi

        # otherwise authenticate with tailscale
        ${tailscale}/bin/tailscale up --login-server=${loginServer} -authkey=${preAuthKey}
      '';
  };
}
```

cc existing maintainers of both packages // @kradalby @danderson @mbaillie @twitchyliquid64

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204622
