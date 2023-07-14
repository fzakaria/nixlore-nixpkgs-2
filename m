From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitw: init at unstable-2023-04-08
Date: Fri, 14 Jul 2023 22:27:52 +0000
Message-ID: <243544.rc1264217778@nixpkgs.nixlore.dev>
In-Reply-To: <243544.patch.6b03dac9d4b9@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev> <243544.patch.6b03dac9d4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544#discussion_r1264217778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -156,7 +163,9 @@ let
>  
>        client = { pkgs, ... }:
>          {
> -          environment.systemPackages = [ pkgs.bitwarden-cli ];
> +          imports = [ ./common/user-account.nix ];
> +          environment.systemPackages = [ pkgs.bitwarden-cli pkgs.bitw pkgs.libsecret ];

```suggestion
          environment.systemPackages = with pkgs; [ bitwarden-cli bitw libsecret ];
```
