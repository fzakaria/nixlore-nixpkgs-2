From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: init at 1.12.2
Date: Thu, 03 Aug 2023 00:30:28 +0000
Message-ID: <241997.rc1282526847@nixpkgs.nixlore.dev>
In-Reply-To: <241997.patch.59e85cb8abd3@nixpkgs.nixlore.dev>
References: <241997@nixpkgs.nixlore.dev> <241997.patch.59e85cb8abd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241997#discussion_r1282526847
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1678,6 +1678,11 @@ with pkgs;
>  
>    etlegacy = callPackage ../games/etlegacy { lua = lua5_4; };
>  
> +  fastfetch = darwin.apple_sdk_11_0.callPackage ../tools/misc/fastfetch {
> +    inherit (darwin.apple_sdk_11_0.frameworks) AppKit Cocoa CoreDisplay CoreVideo CoreWLAN DisplayServices
> +      Foundation IOBluetooth MediaRemote OpenCL;

```suggestion
    inherit (darwin.apple_sdk_11_0.frameworks)
       AppKit Cocoa CoreDisplay CoreVideo CoreWLAN DisplayServices
      Foundation IOBluetooth MediaRemote OpenCL;
```

I prefer one per line, but this should be sufficient
