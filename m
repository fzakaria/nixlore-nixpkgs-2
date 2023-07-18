From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: fix missing dependency on darwin
Date: Tue, 18 Jul 2023 21:39:25 +0000
Message-ID: <244180.rc1267329336@nixpkgs.nixlore.dev>
In-Reply-To: <244180.patch.250ddaff9eff@nixpkgs.nixlore.dev>
References: <244180@nixpkgs.nixlore.dev> <244180.patch.250ddaff9eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244180#discussion_r1267329336
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37754,7 +37754,7 @@ with pkgs;
>    superTux = callPackage ../games/supertux { };
>  
>    superTuxKart = callPackage ../games/super-tux-kart {

```suggestion
  superTuxKart = darwin.apple_sdk_11_0.callPackage ../games/super-tux-kart {
```

This one I'm not sure about, but for consistency maybe better?
