From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: reintroduce the systemd lib output
Date: Tue, 06 Oct 2020 19:56:05 +0000
Message-ID: <99881.rc500558673@nixpkgs.nixlore.dev>
In-Reply-To: <99881.patch.74610678215d@nixpkgs.nixlore.dev>
References: <99881@nixpkgs.nixlore.dev> <99881.patch.74610678215d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99881#discussion_r500558673
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -266,10 +268,39 @@ in stdenv.mkDerivation {
>  
>      # "kernel-install" shouldn't be used on NixOS.
>      find $out -name "*kernel-install*" -exec rm {} \;
> +
> +    # Keep only libudev and libsystemd in the lib output.
> +    mkdir -p $out/lib
> +    mv $lib/lib/security $lib/lib/libnss* $out/lib/

I actually wonder why

```
./lib/libnss_myhostname.so.2
./lib/libnss_systemd.so.2
./lib/libnss_mymachines.so.2
./lib/libnss_resolve.so.2
```

are not part of the `$lib` output?  Commit history doesnt really help here. But I see no point in _not_ having them in `$lib` ?  This is not your fault; but I just wonder what the historic reason is... I would actually just move them to the `$lib` output
