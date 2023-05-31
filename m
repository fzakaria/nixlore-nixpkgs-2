From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 8.2.0 -> 8.2.1 and fix build failure
Date: Wed, 31 May 2023 13:54:50 +0000
Message-ID: <235043.rc1211761265@nixpkgs.nixlore.dev>
In-Reply-To: <235043.rc1211354908@nixpkgs.nixlore.dev>
References: <235043@nixpkgs.nixlore.dev> <235043.rc1211354908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235043#discussion_r1211761265
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -6,24 +6,33 @@
> [...]
> +  version = "8.2.1";
>  
>    src = with lib; fetchFromGitHub {
>      owner = "OSGeo";
>      repo = "grass";
>      rev = version;
> -    sha256 = "sha256-VK9FCqIwHGmeJe5lk12lpAGcsC1aPRBiI+XjACXjDd4=";
> +    sha256 = "sha256:02fxcpdwkjis0i5mqks1by4kwazi1947flmhfd0yz2xxgdvx0wsk";

It's a different encoding of the same hash. I use `nix (Nix) 2.3.16` on the machine I did my build on; my machines with newer Nix also generate the other form of hash.

Converting:

```sh
nix --extra-experimental-features nix-command hash to-base64 'sha256:02fxcpdwkjis0i5mqks1by4kwazi1947flmhfd0yz2xxgdvx0wsk'
```

Output:
```
U3PQd3u9i+9Bc7BSd0gK8Ss+iV9BT1xLBDrKydtl3Qk=
```

I've switched it and also use the new `hash` now.
