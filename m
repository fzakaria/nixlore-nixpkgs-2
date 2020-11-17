From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Tue, 17 Nov 2020 12:35:53 +0000
Message-ID: <103783.rc525120808@nixpkgs.nixlore.dev>
In-Reply-To: <103783.patch.ba9d95ca8f5d@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev> <103783.patch.ba9d95ca8f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#discussion_r525120808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,9 +1,213 @@
> [...]
> +
> +  meta = {
> +    description = "High-level performance-oriented dynamical language for technical computing";
> +    homepage = "https://julialang.org/";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ raskin rob garrison ];
> +    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = "High-level performance-oriented dynamical language for technical computing";
    homepage = "https://julialang.org/";
    license = licenses.mit;
    maintainers = with maintainers; [ raskin rob garrison ];
    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
  };
```
