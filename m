From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyvips: init at 2.1.12
Date: Sat, 26 Sep 2020 19:05:35 +0000
Message-ID: <98866.rc495485835@nixpkgs.nixlore.dev>
In-Reply-To: <98866.patch.9742486e845b@nixpkgs.nixlore.dev>
References: <98866@nixpkgs.nixlore.dev> <98866.patch.9742486e845b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98866#discussion_r495485835
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5892,6 +5892,8 @@ in {
>  
>    pyviz-comms = callPackage ../development/python-modules/pyviz-comms { };
>  
> +  pyvips = callPackage ../development/python-modules/pyvips { };

to avoid pulling python packages of the same name
```suggestion
  pyvips = callPackage ../development/python-modules/pyvips {
    inherit (pkgs) pkg-config vips glib;
  };
```
