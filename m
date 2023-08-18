From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mommy: init at 1.2.3
Date: Fri, 18 Aug 2023 23:15:17 +0000
Message-ID: <250034.rc1298917988@nixpkgs.nixlore.dev>
In-Reply-To: <250034.rc1298916049@nixpkgs.nixlore.dev>
References: <250034@nixpkgs.nixlore.dev> <250034.rc1298916049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250034#discussion_r1298917988
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mommy/default.nix b/pkgs/tools/misc/mommy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "mommy";
> +  version = "1.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "FWDekker";
> +    repo = pname;

This is not applicable because this `mkDerivation` call is `rec`, not a lambda, so `overrideAttrs` will not internally propagate.

(And is therefore a nitpick of minuscule proportions, functionality should be correct)
