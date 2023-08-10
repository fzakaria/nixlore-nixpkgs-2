From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: 4.0.2 -> 4.2.0
Date: Thu, 10 Aug 2023 11:22:38 +0000
Message-ID: <222176.rc1289975774@nixpkgs.nixlore.dev>
In-Reply-To: <222176.patch.a03a8db8b914@nixpkgs.nixlore.dev>
References: <222176@nixpkgs.nixlore.dev> <222176.patch.a03a8db8b914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222176#discussion_r1289975774
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
> @@ -1,77 +1,63 @@
> [...]
> -    src = old.src.override {
> -      inherit version;
> -      hash = "sha256-0rUlXHxjSbwb0eWeCM0SrLvWPOZJ8liHVXg6qU37axo=";
> -    };
> -    disabledTests = [ "test_bytes_args" ]; # https://github.com/pallets/click/commit/6e05e1fa1c2804
> -  });
> -in buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {

```suggestion
python3Packages.buildPythonApplication rec {
```

`python3Packages.buildPythonApplication` does not support the `finalAttrs` pattern, as far as I am aware.
(Fixes eval)
