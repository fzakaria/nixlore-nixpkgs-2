From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afsctool: init at 1.7.0
Date: Mon, 06 Jun 2022 00:09:48 +0000
Message-ID: <176485.rc889755283@nixpkgs.nixlore.dev>
In-Reply-To: <176485.patch.3afa315b1bad@nixpkgs.nixlore.dev>
References: <176485@nixpkgs.nixlore.dev> <176485.patch.3afa315b1bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176485#discussion_r889755283
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1049,6 +1049,8 @@ with pkgs;
>  
>    afpfs-ng = callPackage ../tools/filesystems/afpfs-ng { };
>  
> +  afsctool = callPackage ../tools/filesystems/afsctool { };

```suggestion
  afsctool = callPackage ../tools/filesystems/afsctool { 
    inherit (darwin.apple_sdk.frameworks) CoreServices;
  };
```
