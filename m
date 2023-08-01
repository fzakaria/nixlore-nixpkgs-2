From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: init at 1.12.2
Date: Tue, 01 Aug 2023 16:00:46 +0000
Message-ID: <241997.rc1280854014@nixpkgs.nixlore.dev>
In-Reply-To: <241997.patch.59e85cb8abd3@nixpkgs.nixlore.dev>
References: <241997@nixpkgs.nixlore.dev> <241997.patch.59e85cb8abd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241997#discussion_r1280854014
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1599,6 +1599,10 @@ with pkgs;
>  
>    etlegacy = callPackage ../games/etlegacy { lua = lua5_4; };
>  
> +  fastfetch = callPackage ../tools/misc/fastfetch { };

```suggestion
  fastfetch = darwin.apple_sdk_11_0.callPackage ../tools/misc/fastfetch {
    inherit (darwin.apple_sdk_11_0.frameworks) AppKit Cocoa CoreDisplay CoreVideo CoreWLAN DisplayServices
                                               Foundation IOBluetooth MediaRemote OpenCL;
  };
```
