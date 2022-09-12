From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Mon, 12 Sep 2022 21:56:46 +0000
Message-ID: <190960.rc968967669@nixpkgs.nixlore.dev>
In-Reply-To: <190960.patch.e09449491576@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.patch.e09449491576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r968967669
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
> @@ -27,10 +40,39 @@ stdenv.mkDerivation rec {
> [...]
> +        ''
> +          unpackPhase
> +          cd "''${sourceRoot:-.}"
> +          git init
> +          git add -A
> +          spatch --sp-file "${./hardcode-gsettings.cocci}" --dir . --in-place
> +          git diff > "$out"
> +        '';

We could even move this as a helper into `gnome` or top-level namespace.
