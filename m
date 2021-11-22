From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vengi-tools: init at 0.0.14
Date: Mon, 22 Nov 2021 18:23:53 +0000
Message-ID: <146902.rc754532532@nixpkgs.nixlore.dev>
In-Reply-To: <146902@nixpkgs.nixlore.dev>
References: <146902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146902#discussion_r754532532
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
> @@ -11,6 +16,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-F//+3L5Ozrw6s7t4LrcUmO7sN30ZSESdrPAYX57zgr8=";
>    };
>  
> +  # https://github.com/g-truc/glm/pull/1055
> +  # Fix more implicit-int-float-conversion warnings
> +  # (https://github.com/g-truc/glm/pull/986 wasn't enough, and -Werror is used)
> +  patches = [(fetchpatch {
> +    url = "https://github.com/g-truc/glm/commit/bd9b5060bc3b9581090d44f15b4e236566ea86a6.patch";

I'd rather use the fork url, to make it clear it's not an upstream patch (yet).

```suggestion
    url = "https://github.com/kraj/glm/commit/bd9b5060bc3b9581090d44f15b4e236566ea86a6.patch";
```

And please send this as its own PR, for #144627
