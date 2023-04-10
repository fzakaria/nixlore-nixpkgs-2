From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: 0.3.3 -> 0.4.0
Date: Mon, 10 Apr 2023 01:22:00 +0000
Message-ID: <225421.rc1161371124@nixpkgs.nixlore.dev>
In-Reply-To: <225421.patch.9be0c651cd5f@nixpkgs.nixlore.dev>
References: <225421@nixpkgs.nixlore.dev> <225421.patch.9be0c651cd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225421#discussion_r1161371124
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6345,9 +6345,7 @@ with pkgs;
>  
>    agebox = callPackage ../tools/security/agebox { };
>  
> -  age-plugin-yubikey = callPackage ../tools/security/age-plugin-yubikey {
> -    inherit (pkgs.darwin.apple_sdk.frameworks) Foundation PCSC;
> -  };
> +  age-plugin-yubikey = callPackage ../tools/security/age-plugin-yubikey { };

```suggestion
  age-plugin-yubikey = darwin.apple_sdk_11_0.callPackage ../tools/security/age-plugin-yubikey { };
```

You upgraded the darwin sdk version in this PR. If sdk_11 is actually a requirement now, then it is recommended to make this change. On Linux the effect will be the same as `callPackage`.

https://nixos.org/manual/nixpkgs/stable/#sec-darwin
