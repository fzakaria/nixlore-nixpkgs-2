From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Fri, 14 Jul 2023 22:45:02 +0000
Message-ID: <228387.rc1264225041@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.dddace33df38@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.dddace33df38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1264225041
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
> @@ -48,6 +49,10 @@ stdenv.mkDerivation rec {
>      ++ lib.optional withPAM pam
>      ++ lib.optional (!withPAM) libxcrypt;
>  
> +  passthru.tests = {
> +    doas = nixosTests.doas;

```suggestion
    inherit (nixosTexts) doas;
```
