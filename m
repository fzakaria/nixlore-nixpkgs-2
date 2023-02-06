From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sharing: init at 1.2.2
Date: Mon, 06 Feb 2023 06:40:12 +0000
Message-ID: <209632.rc1096992060@nixpkgs.nixlore.dev>
In-Reply-To: <209632.rc1096818328@nixpkgs.nixlore.dev>
References: <209632@nixpkgs.nixlore.dev> <209632.rc1096818328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209632#discussion_r1096992060
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sharing.nix b/nixos/modules/programs/sharing.nix
> @@ -0,0 +1,19 @@
> [...]
> +with lib;
> +{
> +  options.programs.sharing = {
> +    enable = mkEnableOption (lib.mdDoc ''
> +      sharing, a CLI tool for sharing files.
> +
> +      Note that it will opens the 7478 port for TCP in the firewall, which is needed for it to function properly.
> +    '');

instructions for the html manual can be found in the nixos manual in [chapter 73](https://nixos.org/manual/nixos/stable/index.html#chap-contributing), the manpages can be built with `nix-build nixos/release.nix -A manpages.x86_64-linux` and viewed with `man -l path/to/configuration.nix.5` in the generated result path. if you build your system with `-I nixpkgs=/path/to/your/repo` and have documentation enabled (the default) the generated manual will be installed in the system, html manual can be opened with `nixos-help` and the manpage with `man configuration.nix`.
