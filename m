From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binserve: init at 0.2.0
Date: Tue, 28 Jun 2022 05:30:25 +0000
Message-ID: <179364.rc908047620@nixpkgs.nixlore.dev>
In-Reply-To: <179364.patch.546489d01756@nixpkgs.nixlore.dev>
References: <179364@nixpkgs.nixlore.dev> <179364.patch.546489d01756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179364#discussion_r908047620
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -275,6 +275,8 @@ with pkgs;
>  
>    bingo = callPackage ../development/tools/bingo {};
>  
> +  binserve = callPackage ../servers/binserve { };

```suggestion
  binserve = callPackage ../servers/binserve {
    inherit (darwin.apple_sdk.frameworks) CoreServices;
  };
```
