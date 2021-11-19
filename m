From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: remove serialSpeed option
Date: Fri, 19 Nov 2021 08:57:00 +0000
Message-ID: <146525.rc752982201@nixpkgs.nixlore.dev>
In-Reply-To: <146525.rc752601976@nixpkgs.nixlore.dev>
References: <146525@nixpkgs.nixlore.dev> <146525.rc752601976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146525#discussion_r752982201
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -92,17 +92,6 @@ in
>          '';
>        };
>  
> -      serialSpeed = mkOption {

Please add this than to the module to deprecate it properly.

```nix
  imports = [
    (mkRemovedOptionModule [ "services" "getty" "serialSpeed" ] ''set non-standard baudrates with `boot.kernelParams` i.e.  boot.kernelParams = ["console=ttyS2,1500000"];'')
  ];
```
