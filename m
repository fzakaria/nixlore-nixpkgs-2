From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jug: fix tests
Date: Tue, 08 Sep 2020 23:47:29 +0000
Message-ID: <97482.rc485255551@nixpkgs.nixlore.dev>
In-Reply-To: <97482.patch.218dbd832a4f@nixpkgs.nixlore.dev>
References: <97482@nixpkgs.nixlore.dev> <97482.patch.218dbd832a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97482#discussion_r485255551
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jug/default.nix b/pkgs/development/python-modules/jug/default.nix
> @@ -21,6 +22,9 @@ buildPythonPackage rec {
>      sha256 = "859a4b4cb26a0010299b189c92cfba626852c97a38e22f3d1b56e4e1d8ad8620";
>    };
>  
> +  checkInputs = [ pytest pytestCheckHook ];

checkhook will bring in pytest, shouldn't need both
```suggestion
  checkInputs = [ pytestCheckHook ];
```
