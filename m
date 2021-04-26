From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Mon, 26 Apr 2021 09:31:20 +0000
Message-ID: <107599.rc620128308@nixpkgs.nixlore.dev>
In-Reply-To: <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
References: <107599@nixpkgs.nixlore.dev> <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107599#discussion_r620128308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +      cd ovftool
> +    fi
> +
> +    # Verify the hash with nix-hash before proceeding to ensure reproducibility.
> +    echo "Expected hash: $postUnpackHash" >&2
> +    local ovftool_hash
> +    ovftool_hash="$(nix-hash --type sha256 --base32 .)"
> +    echo "Actual hash:   $ovftool_hash" >&2

Please only print this if the has is mismatched.
