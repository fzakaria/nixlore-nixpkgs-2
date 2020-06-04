From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skein: init at 0.8.0
Date: Thu, 04 Jun 2020 19:28:44 +0000
Message-ID: <89099.rc435499463@nixpkgs.nixlore.dev>
In-Reply-To: <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
References: <89099@nixpkgs.nixlore.dev> <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89099#discussion_r435499463
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6338,6 +6338,8 @@ in {
>  
>    python_statsd = callPackage ../development/python-modules/python_statsd { };
>  
> +  skein = disabledIf isPy27 (callPackage ../development/python-modules/skein { });

buildPythonPackage can handle this in the expression
```suggestion
  skein = callPackage ../development/python-modules/skein { };
```
