From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: services.tailscale.loginServer && services.tailscale.preAuthKey && systemd.services.tailscale-autoconnect
Date: Mon, 05 Dec 2022 14:13:56 +0000
Message-ID: <204622.c1337441247@nixpkgs.nixlore.dev>
In-Reply-To: <204622@nixpkgs.nixlore.dev>
References: <204622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204622#issuecomment-1337441247
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did actually just write another iteration of this for my blog (in an upcoming post about Terraform crimes), but I put the authkey in `/etc/tailscale/authkey`. My implementation has a systemd one shot job that connects the machine to Tailscale after lustrating the key over from Ubuntu running cloud-init and nixos-infect. You can see my code here: https://github.com/Xe/automagic-terraform-nixos/blob/main/main.tf#L51-L83

I would find this useful, especially because it would make it a lot easier for me to automate the creation of NixOS machines on my tailnet.

I have to admit that the `sleep 2` is there as a part of the hacking process for that Minecraft post and is fairly arbitrarily chosen (sleeping for 1 second wasn't reliable enough). At the time `tailscale up` didn't wait for `tailscaled` to be ready and now it does, so that `sleep 2` may not actually be relevant.

I'd also suggest creating a separate `autoLogin` or `autoConnect` set of options for this, IE:

```nix
 options.services.tailscale.autoConnect = {
    enable = mkEnableOption "Enables automatic connection to your tailnet via the following options";
 
    loginServer = mkOption {
        type = types.str;
        default = "https://controlplane.tailscale.com";
        description = lib.mdDoc ''Base URL of the Tailscale (or Headscale) control server.'';
        example = literalExpression ''"https://controlplane.example.com"'';
    };

    preAuthKey = mkOption {
        type = types.str;
        default = "/var/lib/tailscale/auth.key";
        description = lib.mdDoc ''Node pre-authentication key; if it begins with "file:", then it's a path to a file containing the authkey'';
        example = literalExpression ''"/var/lib/tailscale/auth.key"'';
    };
  }
```

Then you could have your `mkIf` on `config.services.tailscale.autoConnect.enable` instead. You could also add a ConditionPathExists to the oneshot job for the preAuthKey path that the user provides.
