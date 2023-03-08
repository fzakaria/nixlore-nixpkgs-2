From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Wed, 08 Mar 2023 13:34:07 +0000
Message-ID: <215626.rc1129436656@nixpkgs.nixlore.dev>
In-Reply-To: <215626.patch.b80328454865@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev> <215626.patch.b80328454865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#discussion_r1129436656
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/celeste/default.nix b/pkgs/applications/networking/sync/celeste/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    pushd $cargoDepsCopy/librclone
> +    oldHash=$(sha256sum src/lib.rs | cut -d " " -f 1)
> +    patch -p1 < ${librclone-mismatched-types-patch}
> +    substituteInPlace .cargo-checksum.json \
> +      --replace $oldHash $(sha256sum src/lib.rs | cut -d " " -f 1)
> +    popd
> +  '';
> +

```suggestion

  # Cargo.lock is outdated
  preConfigure = ''
    cargo update --offline
  '';

```
