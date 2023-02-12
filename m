From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Sun, 12 Feb 2023 00:09:54 +0000
Message-ID: <215860.rc1103713674@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103690933@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103690933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103713674
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
> @@ -110,10 +110,13 @@ stdenv.mkDerivation rec {
> [...]
>        practices.
>      '';
> -    license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ joshuafern AndersonTorres ];
> -    platforms = platforms.unix;
> +    changelog = "https://github.com/dosbox-staging/dosbox-staging/releases/tag/v${self.version}";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = builtins.attrValues {

I think there's nothing wrong with usage of `with` at such a local scope, and I don't think there is a good alternative until something like [RFC0110](https://github.com/NixOS/rfcs/pull/110) is implemented. Using `attrValues` here makes it a lot less readable to me.
