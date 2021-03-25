From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockpy: init at 5.0.0
Date: Thu, 25 Mar 2021 08:11:45 +0000
Message-ID: <117406.rc601176986@nixpkgs.nixlore.dev>
In-Reply-To: <117406.rc600386287@nixpkgs.nixlore.dev>
References: <117406@nixpkgs.nixlore.dev> <117406.rc600386287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117406#discussion_r601176986
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5717,6 +5717,8 @@ in
>  
>    knockknock = callPackage ../tools/security/knockknock { };
>  
> +  knockpy = python3Packages.callPackage ../tools/security/knockpy { };

What's wrong with using `python3Packages.callPackage` here?

`python3Packages.callPackage` allows to access Python parts and packages directly. Some people are requesting to use it during reviews for a while now.

It's a CLI tool and there is no module, thus using `toPythonApplication` wouldn't not help. Using `python3Packages.callPackage` allows to quickly change it to a Python package, if that it added/needed in the future, as the differences between `buildPythonApplication` and `buildPythonPackage` would be minimal.
