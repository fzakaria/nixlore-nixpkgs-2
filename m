From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Fri, 07 Oct 2022 09:34:17 +0000
Message-ID: <189718.rc989892566@nixpkgs.nixlore.dev>
In-Reply-To: <189718.patch.c90b6a859bba@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.patch.c90b6a859bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r989892566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9917,6 +9917,11 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) IOKit;
>    };
>  
> +  pcscliteWithPolkit = pcsclite.override {
> +    pname = "pcsclite-with-polkit";
> +    polkitSupport = true;
> +  };

```suggestion
  pcscliteWithPolkit = pcsclite.override { polkitSupport = true; };
```
