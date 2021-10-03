From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Sun, 03 Oct 2021 15:49:44 +0000
Message-ID: <140383.rc720847702@nixpkgs.nixlore.dev>
In-Reply-To: <140383.patch.28383a922e56@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.patch.28383a922e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r720847702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
> @@ -0,0 +1,33 @@
> [...]
> +    };
> +  }
> +EOF
> +
> +done
> +
> +echo ']' >> pkgs/coreboot/.files.nix.tmp
> +mv pkgs/coreboot/.files.nix.tmp pkgs/coreboot/files.nix

```suggestion
	cat << EOF >> $tmp
  {
    name = "$name";
    archive = fetchurl {
      sha256 = "$hash";
      url = "$url";
    };
  }
EOF

done

echo ']' >> $tmp
mv $tmp pkgs/coreboot/files.nix
```
