From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Mon, 26 Apr 2021 09:25:16 +0000
Message-ID: <107599.rc620123755@nixpkgs.nixlore.dev>
In-Reply-To: <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
References: <107599@nixpkgs.nixlore.dev> <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107599#discussion_r620123755
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ln -s "${openssl_1_0_2.lib}/lib/libcrypto.so" \
      "$out/lib/$pname/libcrypto.so.1.0.2"
    ln -s "${openssl_1_0_2.lib}/lib/libssl.so" \
```
