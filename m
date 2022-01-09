From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 17:58:04 +0000
Message-ID: <154154.rc780813168@nixpkgs.nixlore.dev>
In-Reply-To: <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780813168
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-escaping.nix b/nixos/tests/systemd-escaping.nix
> @@ -0,0 +1,37 @@
> [...]
> +{
> +  name = "systemd-escaping";
> +
> +  machine = { pkgs, lib, utils, ... }: {
> +    systemd.services.echo =
> +      { description = "Echo to the journal";
> +        serviceConfig.Type = "oneshot";
> +        serviceConfig.ExecStart = ''

I think you mean to use `startCommands` here.
