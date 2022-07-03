From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Sun, 03 Jul 2022 18:16:29 +0000
Message-ID: <160978.rc912520265@nixpkgs.nixlore.dev>
In-Reply-To: <160978.patch.adf075290487@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev> <160978.patch.adf075290487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#discussion_r912520265
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/overrides.nix b/pkgs/applications/editors/vscode/extensions/overrides.nix
> @@ -0,0 +1,301 @@
> [...]
> +}:
> +
> +let inherit (lib) maintainers licenses;
> +  inherit (vscode-utils) fetchVsixFromVscodeMarketplace buildVscodeMarketplaceExtension;
> +
> +in
> +# note: this doesn't seem to work well with aliases, gonna need help on that
> +self: super: {

@jonringer for many of these packages, there were overrides that were only setting the maintainers list - I don't think `maintainers` makes much sense for auto-generated package definitions so I removed them. [`612fdf0` (#160978)](https://github.com/NixOS/nixpkgs/pull/160978/commits/612fdf081ef7b9e737fa0c4201d5d0c9aea87332)
