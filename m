From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scapy: build with libpcap
Date: Sun, 30 Oct 2022 20:12:39 +0000
Message-ID: <186349.rc1008920011@nixpkgs.nixlore.dev>
In-Reply-To: <186349.rc944907482@nixpkgs.nixlore.dev>
References: <186349@nixpkgs.nixlore.dev> <186349.rc944907482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186349#discussion_r1008920011
X-GitHub-Login: Et7f3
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

The check in you postPatch should always be useless since this package take libpcap as input. It is fine to be safer. I don't know if code change and the patch can not be applied if the build fail. If it fail then it is 100% dead code.
