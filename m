From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pomegranate: 0.11.2 -> 0.13.5
Date: Sat, 08 May 2021 20:37:00 +0000
Message-ID: <121924.rc628793805@nixpkgs.nixlore.dev>
In-Reply-To: <121924.patch.5cae20fd0c33@nixpkgs.nixlore.dev>
References: <121924@nixpkgs.nixlore.dev> <121924.patch.5cae20fd0c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121924#discussion_r628793805
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -1,19 +1,41 @@
> [...]
>      repo = pname;
>      owner = "jmschrei";
>      rev = "v${version}";
> -    sha256 = "070ciwww1lhjmfwd5n1kcwgxwbgdfvmhjs4l156bnf08z9dlrafl";
> +    sha256 = "1hbxchp3daykkf1fa79a9mh34p78bygqcf1nv4qwkql3gw0pd6l7";
>    };
>  
> +  patches = lib.versionOlder version "13.6" [

oh, right, sorry `lib.versionOlder version "13.6"` just returns a bool
```suggestion
  patches = lib.optionals (lib.versionOlder version "13.6") [
```
