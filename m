From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zict: disable python 2 and 3.5.
Date: Thu, 10 Sep 2020 02:19:37 +0000
Message-ID: <97605.rc486023071@nixpkgs.nixlore.dev>
In-Reply-To: <97605.patch.a7e0e2ad5462@nixpkgs.nixlore.dev>
References: <97605@nixpkgs.nixlore.dev> <97605.patch.a7e0e2ad5462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97605#discussion_r486023071
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
> @@ -35,11 +36,14 @@ buildPythonPackage rec {
>      sha256 = "469e505fd7ce75f600188bdb69a95641899d5b372f74246c8f308376b6929e9c";
>    };
>  
> +  # zict dependency is now python 3.6+ only
> +  disabled = !(pythonAtLeast "3.6");

```suggestion
  disabled = pythonOlder "3.6";
```
