From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Thu, 25 Jun 2020 18:19:29 +0000
Message-ID: <91460.rc445750293@nixpkgs.nixlore.dev>
In-Reply-To: <91460.rc445561288@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev> <91460.rc445561288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#discussion_r445750293
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diskonaut/default.nix b/pkgs/tools/misc/diskonaut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "diskonaut";
> +  version = "1.15.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "imsnif";
> +    repo = "diskonaut";
> +    rev = "f716f629c0a2c5e9c20e5e81c6ba260b357c9ed3";
> +    sha256 = "0r2f3rljq82c8vzmg9anwxiz3bbsn1n4g9vmnda4hg9kxg96v26a";

> First of all, since `version` is already a string, they are equivalent, so `version == "${version}"`. However, the former is simpler and the latter is more work for the interpreter (since it has to process the antiquotation).
> 
> 
> 
> In the case of versions using a string with antiquotation can be useful when the tag contains the version number as an affix. For example, many projects prefix git version tags with *v*, so in that case you could use:
> 
> 
> 
> ```
> 
> rev = "v${version}";
> 
> ```

Ahhh, `rev = "v${version}";` is the exact case I was thinking of.
The dots in my head just sort of fail to connect at times 🤪
Thanks!
