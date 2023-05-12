From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Fri, 12 May 2023 13:42:14 +0000
Message-ID: <228387.rc1192396274@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.f99c00cdc7cd@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.f99c00cdc7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1192396274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas-sudo-shim/default.nix b/pkgs/tools/security/doas-sudo-shim/default.nix
> @@ -41,6 +42,8 @@ stdenv.mkDerivation rec {
>        ${doas-sudo-shim}/bin/sudo -h > $out
>        grep -q "Execute a command as another user using doas(1)" $out
>      '';
> +
> +    doas-sudo-shim = nixosTests.doas-sudo-shim;

```suggestion
    inherit (nixosTests) doas-sudo-shim;
```
