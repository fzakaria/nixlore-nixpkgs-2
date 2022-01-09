From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 18:28:13 +0000
Message-ID: <154154.rc780816152@nixpkgs.nixlore.dev>
In-Reply-To: <154154.rc780813168@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.rc780813168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780816152
X-GitHub-Login: pennae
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

we'll replace this with a test for the new `*Commands` attrs once the interface can be considered settled. right now it's just here to keep escapeSystemdExecArg honest :)
