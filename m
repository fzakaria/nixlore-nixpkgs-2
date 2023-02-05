From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sharing: init at 1.2.2
Date: Sun, 05 Feb 2023 22:17:50 +0000
Message-ID: <209632.rc1096818328@nixpkgs.nixlore.dev>
In-Reply-To: <209632.patch.ef48eb2dd065@nixpkgs.nixlore.dev>
References: <209632@nixpkgs.nixlore.dev> <209632.patch.ef48eb2dd065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209632#discussion_r1096818328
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

that will still not render correctly because of the trailing `.\n`, to which mkEnableOption appends *another* `.`. probably better to `mkEnableOption "" // { description = lib.mdDoc ...; }` with the full text from before
