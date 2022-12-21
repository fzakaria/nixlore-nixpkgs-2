From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 21 Dec 2022 22:11:57 +0000
Message-ID: <207115.rc1054880810@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1054880810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  postInstall = ''
> +    cat ${ipa-client-install} > $out/sbin/ipa-client-install
> +  '';
> +
> +  postFixup = ''
> +    wrapPythonPrograms
> +    rmdir -p --ignore-fail-on-non-empty \
> +      $out/etc/ipa $out/var/lib/ipa-client/sysrestore

```suggestion
    rm -rf $out/etc/ipa $out/var/lib/ipa-client/sysrestore
```
