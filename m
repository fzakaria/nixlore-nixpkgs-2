From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 06 Mar 2021 09:10:26 +0000
Message-ID: <98734.rc588857305@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r588857305
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "0bin";
> +    rev = "v${version}";
> +    sha256 = "1dfy3h823ylz4w2vv3mrmnmiyvf6rvyvsp4j3llr074w9id0zy16";
> +  };
> +
> +  disabled = python3Packages.pythonOlder "3.7";
> +
> +  nativeBuildInputs = with python3Packages; [ doit pyscss nodePackages.uglify-js ];

I would not import `doit` from `all-packages.nix` and use `doit` right after `with python3Packages`, although the result is similar. And to make that even clearer, I would put here:

```suggestion
  nativeBuildInputs = [
    python3Packages.doit
    python3Packages.pycss
    nodePackages.uglify-js
  ];
```
