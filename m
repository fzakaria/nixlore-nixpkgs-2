From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwg-look: init at v0.2.4
Date: Sat, 09 Sep 2023 07:06:30 +0000
Message-ID: <247157.rc1320502257@nixpkgs.nixlore.dev>
In-Reply-To: <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev> <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157#discussion_r1320502257
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  vendorHash = "sha256-dev+TV6FITd29EfknwHDNI0gLao7gsC95Mg+3qQs93E=";
> +
> +  # Replace /usr/ directories with the packages output location
> +  # This means it references the correct path
> +  patches = [ ./fix-paths.patch ];
> +
> +  postPatch = ''
> +    sed -i 's|@out@|'"''${out}"'|g' main.go tools.go

```suggestion
    substituteInPlace main.go tools.go --replace '@out@' $out
```
