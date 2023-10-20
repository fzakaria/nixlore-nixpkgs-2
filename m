From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Fri, 20 Oct 2023 14:02:13 +0000
Message-ID: <254813.rc1367019222@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1367019222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -1,85 +1,51 @@
> [...]
>  
> -  cargoHash = "sha256-g2w3lZXQ3Kg3ydKdFs8P2lOPfIkfTbAF0MhxsJoX/E4=";
> +  cargoHash = "sha256-ki95NPFXuWP0l/127ySPvXJAVKqrNXjsasFkaKrgkvs=";
>  
>    nativeBuildInputs = [
>      cmake # for oqs build in the oqs-sys crate
> -    makeWrapper # for the rp shellscript
>      pkg-config # let libsodium-sys-stable find libsodium

```
    cmake # for oqs build in the oqs-sys crate
    pkg-config
```
I'd rather would not comment this so detailed because there are surely other crates using pkg-config and collecting them is not productive work, also this would suggest that when this crate is removed, we can remove pkg-config, which I doubt.
