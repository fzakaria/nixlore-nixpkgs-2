From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Mon, 13 Dec 2021 10:44:12 +0000
Message-ID: <150488.rc767605648@nixpkgs.nixlore.dev>
In-Reply-To: <150488.patch.c42362918379@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.patch.c42362918379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r767605648
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +
> +let
> +  themes-arg-string = lib.strings.concatMapStrings (theme: "-t ${theme} ") nordzy-themes;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "nordzy-icon-theme";
> +  version = "5c247a4f19cf9849615631d1bf77727b945b634e";

Maybe this is toooooo long for `version`?
Shall we move this to `rev` and just set `unstable-yyyy-mm-dd` or follow [RFC 107](https://github.com/NixOS/rfcs/blob/083116c0be0315977d7852b02b3f54c1fb766e62/rfcs/0107-version-normalization.md) for `version`?
