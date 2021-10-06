From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Wed, 06 Oct 2021 19:36:24 +0000
Message-ID: <140627.rc723617796@nixpkgs.nixlore.dev>
In-Reply-To: <140627.patch.702a6b7e65d6@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.patch.702a6b7e65d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r723617796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -1,28 +1,64 @@
> [...]
>  
> -  propagatedBuildInputs = [ typed-ast psutil mypy-extensions typing-extensions ];
> +  patches = [
> +    # FIXME: Remove patch after upstream has decided the proper solution.
> +    #        https://github.com/python/mypy/pull/11143
> +    (fetchpatch {
> +      url = "https://github.com/python/mypy/commit/f1755259d54330cd087cae763cd5bbbff26e3e8a.patch";
> +      sha256 = "1gwxjxchn22dk7iqfykghgpxh6mqwm9fng9pkbq5bayyfp96s3b5";

```suggestion
      sha256 = "sha256-5gPahX2X6+/qUaqDQIGJGvh9lQ2EDtks2cpQutgbOHk=";
```
Did you use nix-prefetch-url? That will not work because nix normalizes the patch and removes some extra information which is not really necessary for the patch to apply.
