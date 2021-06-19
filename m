From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] truecrack: init at 3.6
Date: Sat, 19 Jun 2021 23:10:36 +0000
Message-ID: <127518.rc654850975@nixpkgs.nixlore.dev>
In-Reply-To: <127518.patch.6a8342b2a4d2@nixpkgs.nixlore.dev>
References: <127518@nixpkgs.nixlore.dev> <127518.patch.6a8342b2a4d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127518#discussion_r654850975
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9758,6 +9758,10 @@ in
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  truecrack = callPackage ../tools/security/truecrack { cudaSupport = config.cudaSupport or true; };
> +  truecrack-cuda = truecrack.override { cudaSupport = true; };
> +  truecrack-free = truecrack.override { cudaSupport = false; };

```suggestion
  truecrack = callPackage ../tools/security/truecrack { };
  truecrack-cuda = truecrack.override { cudaSupport = true; };
```
