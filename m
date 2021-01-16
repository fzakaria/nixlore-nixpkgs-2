From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:42:25 +0000
Message-ID: <108562.rc558778615@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558616378@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558616378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558778615
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -90,121 +92,147 @@ let
> [...]
> -    broken = enableJIT;
> -    platforms = if overridePlatforms == null then
> -      (with stdenv.lib; platforms.linux ++ platforms.darwin)
> -    else overridePlatforms;
> +    meta = {
> +      homepage = "https://www.gnu.org/software/octave/";
> +      license = stdenv.lib.licenses.gpl3Plus;
> +      maintainers = with stdenv.lib.maintainers; [ raskin doronbehar ];

I can make this change, but because I am trying to work exclusively on octave packages before my school starts again. I am going to ping @7c6f434c and @doronbehar. I think having a separate PR/commit to handle that change would be better than tossing it into the mess of a PR this one is.
