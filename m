From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 05 Jan 2023 14:56:41 +0000
Message-ID: <207115.rc1062566082@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1062566082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  postInstall = ''
> +      echo "
> +       #!${runtimeShell}
> +       echo 'ipa-client-install is not available on NixOS. Please see services.ipa.client, instead.'
> +       exit 1
> +      " > $out/sbin/ipa-client-install
> +  '';

```suggestion
  postInstall = ''
    echo "
      #!${runtimeShell}
      echo 'ipa-client-install is not available on NixOS. Please see services.ipa.client, instead.'
      exit 1
     " > $out/sbin/ipa-client-install
  '';
```
