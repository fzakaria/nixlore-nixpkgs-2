From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scapy: build with libpcap
Date: Fri, 12 Aug 2022 22:27:07 +0000
Message-ID: <186349.rc944907482@nixpkgs.nixlore.dev>
In-Reply-To: <186349.patch.49b097987229@nixpkgs.nixlore.dev>
References: <186349@nixpkgs.nixlore.dev> <186349.patch.49b097987229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186349#discussion_r944907482
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scapy/default.nix b/pkgs/development/python-modules/scapy/default.nix
> @@ -24,8 +25,20 @@ buildPythonPackage rec {
>      sha256 = "0nxci1v32h5517gl9ic6zjq8gc8drwr0n5pz04c91yl97xznnw94";
>    };
>  
> +  patches = [
> +    ./find-library.patch

why not
```suggestion
    (substituteAll {
      src = ./find-library.patch;
      libpcap_file = "${lib.getLib libpcap}/lib/libpcap${stdenv.hostPlatform.extensions.sharedLibrary}";
    })
```
