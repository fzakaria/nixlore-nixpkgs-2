From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.oci: 2.56.0 -> 2.60.0, oci-cli: 3.5.0 -> 3.6.0, lexicon: 3.9.0 -> 3.9.4
Date: Sun, 06 Mar 2022 19:33:02 +0000
Message-ID: <163010.rc820277006@nixpkgs.nixlore.dev>
In-Reply-To: <163010.rc820275635@nixpkgs.nixlore.dev>
References: <163010@nixpkgs.nixlore.dev> <163010.rc820275635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163010#discussion_r820277006
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3406,7 +3406,7 @@ with pkgs;
>  
>    lepton-eda = callPackage ../applications/science/electronics/lepton-eda { };
>  
> -  lexicon = callPackage ../tools/admin/lexicon { };

But building it this way wouldn't recognize `buildPythonApplication`:

```
·> nix-build -A lexicon
error: anonymous function at /home/syane/Projektujo/Aliaj/nixpkgs/pkgs/tools/admin/lexicon/default.nix:1:1 called without required argument 'buildPythonApplication'

       at /home/syane/Projektujo/Aliaj/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
```
