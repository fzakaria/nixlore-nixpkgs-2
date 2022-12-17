From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lima: 0.13.0 -> 0.14.2
Date: Sat, 17 Dec 2022 22:20:13 +0000
Message-ID: <206285.rc1051490853@nixpkgs.nixlore.dev>
In-Reply-To: <206285.patch.fa65a5e2a6b2@nixpkgs.nixlore.dev>
References: <206285@nixpkgs.nixlore.dev> <206285.patch.fa65a5e2a6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206285#discussion_r1051490853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -1,31 +1,40 @@
> [...]
> -  nativeBuildInputs = [ makeWrapper installShellFiles ];
> +  nativeBuildInputs = [ makeWrapper installShellFiles ]
> +    ++ lib.optionals stdenv.isDarwin [ xcbuild.xcrun sigtool ];
>  
>    # clean fails with read only vendor dir
>    postPatch = ''
>      substituteInPlace Makefile --replace 'binaries: clean' 'binaries:'
> +    substituteInPlace Makefile --replace 'codesign --entitlements vz.entitlements -s -' 'codesign --force --entitlements vz.entitlements -s -'

```suggestion
    substituteInPlace Makefile \
      --replace 'binaries: clean' 'binaries:' \
      --replace 'codesign --entitlements vz.entitlements -s -' 'codesign --force --entitlements vz.entitlements -s -'
```
