From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendetex: init at 2.8.9
Date: Sun, 23 Apr 2023 18:39:08 +0000
Message-ID: <227814.rc1174625615@nixpkgs.nixlore.dev>
In-Reply-To: <227814.patch.7ae40019227e@nixpkgs.nixlore.dev>
References: <227814@nixpkgs.nixlore.dev> <227814.patch.7ae40019227e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227814#discussion_r1174625615
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/opendetex/default.nix b/pkgs/tools/typesetting/tex/opendetex/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-8mwXsJImi8jESR87VA9NsUIvH52JJbbrjzpUdKPI+ls=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "install -c -m 775 -g staff" "install -c -m 775" \
> +      --replace "/usr/local" "$out"

To make it build on Darwin:
```suggestion
      --replace "LEXLIB	= -ll" "LEXLIB	= -lfl" \
      --replace "/usr/local" "$out"
```
with a tab before the `=`, or the patch won't take.
