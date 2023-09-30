From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sat, 30 Sep 2023 23:49:32 +0000
Message-ID: <258236.rc1342020725@nixpkgs.nixlore.dev>
In-Reply-To: <258236@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1342020725
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12593,7 +12593,10 @@ with pkgs;
>  
>    rnv = callPackage ../tools/text/xml/rnv { };
>  
> -  roam-research = callPackage ../applications/office/roam-research { };
> +  # Using import because otherwise `.override` would override the `default.nix` arguments.
> +  roam-research = import ../applications/office/roam-research {
> +      inherit stdenv callPackage;
> +    };

```suggestion
  roam-research = callPackage ../applications/office/roam-research { };
```

See [`pkgs/applications/audio/spotify/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/spotify/default.nix) for an example.
