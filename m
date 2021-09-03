From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-learn-extra: init at 0.2.0
Date: Fri, 03 Sep 2021 23:20:42 +0000
Message-ID: <136634.rc702196728@nixpkgs.nixlore.dev>
In-Reply-To: <136634.patch.a9bb7b02c99b@nixpkgs.nixlore.dev>
References: <136634@nixpkgs.nixlore.dev> <136634.patch.a9bb7b02c99b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136634#discussion_r702196728
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn-extra/default.nix b/pkgs/development/python-modules/scikit-learn-extra/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pytestFlagsArray = [ "--pyargs sklearn_extra" ];
> +  disabledTestPaths = [
> +    "benchmarks"
> +    "examples"
> +    "doc"
> +  ];
> +  disabledTests = [
> +    "build"   # writes to home

Y'know you can just do e.g.

```
preCheck = ''
  export HOME=$TMPDIR
'';
```
