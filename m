From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: fix build without cloud support
Date: Sat, 07 Oct 2023 15:09:21 +0000
Message-ID: <258801.rc1349532877@nixpkgs.nixlore.dev>
In-Reply-To: <258801.patch.4b3012c59fcf@nixpkgs.nixlore.dev>
References: <258801@nixpkgs.nixlore.dev> <258801.patch.4b3012c59fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258801#discussion_r1349532877
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10229,6 +10229,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit;
>      protobuf = protobuf3_21;
>    };
> +  netdataCloud = netdata.override {
> +    withCloud = true;

The conditional should go *here*:
```suggestion
    withCloud = !stdenv.isDarwin;
```
