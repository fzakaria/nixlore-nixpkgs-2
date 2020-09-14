From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lint: 0.35.0 -> 0.35.1
Date: Mon, 14 Sep 2020 17:06:01 +0000
Message-ID: <97846.rc488090293@nixpkgs.nixlore.dev>
In-Reply-To: <97846.patch.1e27c32ccc3d@nixpkgs.nixlore.dev>
References: <97846@nixpkgs.nixlore.dev> <97846.patch.1e27c32ccc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97846#discussion_r488090293
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
> @@ -60,9 +63,12 @@ buildPythonPackage rec {
>      "cfnlint.transform"
>    ];
>  
> +  checkInputs = [ pytestCheckHook mock ];

tries to call itself
```suggestion
  checkInputs = [ pytestCheckHook mock ];
  preCheck = ''
    export $out/bin:$PATH
  '';
```
