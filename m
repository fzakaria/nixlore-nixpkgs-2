From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev: point to systemdMinimal all the time
Date: Fri, 27 Jan 2023 15:34:19 +0000
Message-ID: <212975.rc1089099206@nixpkgs.nixlore.dev>
In-Reply-To: <212975.patch.b1fe31a90f7e@nixpkgs.nixlore.dev>
References: <212975@nixpkgs.nixlore.dev> <212975.patch.b1fe31a90f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212975#discussion_r1089099206
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38709,11 +38697,7 @@ with pkgs;
> [...]
>    btcdeb = callPackage ../applications/blockchains/btcdeb { };
>  
> -  jami = callPackages ../applications/networking/instant-messengers/jami {
> -    # TODO: remove once `udev` is `systemdMinimal` everywhere.
> -    udev = systemdMinimal;
> -    jack = libjack2;
> -  };
> +  jami = callPackages ../applications/networking/instant-messengers/jami { };

```suggestion
  jami = callPackages ../applications/networking/instant-messengers/jami {
    jack = libjack2;
  };
```
i assume that was removed by accident.
