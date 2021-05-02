From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Sun, 02 May 2021 20:01:36 +0000
Message-ID: <107599.rc624747366@nixpkgs.nixlore.dev>
In-Reply-To: <107599.rc620123755@nixpkgs.nixlore.dev>
References: <107599@nixpkgs.nixlore.dev> <107599.rc620123755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107599#discussion_r624747366
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +      libgoogleurl.so.59 \
> +      libssoclient.so \
> +      libvim-types.so libvmacore.so libvmomi.so
> +
> +    # ovftool specifically wants 1.0.2 but our libcrypto is named 1.0.0
> +    ln -s "${openssl_1_0_2.out}/lib/libcrypto.so" \
> +      "$out/lib/$pname/libcrypto.so.1.0.2"
> +    ln -s "${openssl_1_0_2.out}/lib/libssl.so" \

openssl_1_0_2 does not appear to have .lib on latest master
