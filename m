From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Sun, 17 Sep 2023 00:02:42 +0000
Message-ID: <254428.rc1328022687@nixpkgs.nixlore.dev>
In-Reply-To: <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1328022687
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "5.7.1";
> +in
> +stdenv.mkDerivation {
> +  pname = "flashprint";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_${version}_amd64.deb";

```suggestion
    url = "http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_${finalAttrs.version}_amd64.deb";
```
