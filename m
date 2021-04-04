From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-lite: init at 2.5.0
Date: Sun, 04 Apr 2021 18:27:50 +0000
Message-ID: <96001.rc606837430@nixpkgs.nixlore.dev>
In-Reply-To: <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
References: <96001@nixpkgs.nixlore.dev> <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96001#discussion_r606837430
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +    # copy headers into the output dir
> +    find ./tensorflow/lite -type f -name '*.h'| while read f; do
> +      chmod -x "$f"
> +      install -D "$f" "$out/include/''${f/.\//}"
> +    done
> +  '';
> +
> +  meta = with; {

```suggestion
  meta = with lib; {
```
