From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 21 Dec 2022 22:12:54 +0000
Message-ID: <207115.rc1054881525@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1054881525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  configureFlags = [
> +   "--with-systemdsystemunitdir=$out/lib/systemd/system"
> +   "--with-ipaplatform=nixos"
> +    "--disable-server"];
> +
> +  postInstall = ''
> +    cat ${ipa-client-install} > $out/sbin/ipa-client-install

```suggestion
    echo "
      #!${runtimeShell}
      echo "ipa-client-install is not available on NixOS. Please see services.ipa.client, instead."
      exit 1
    " > $out/sbin/ipa-client-install
```
