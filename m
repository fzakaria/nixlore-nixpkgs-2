From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahclient: 7.6.21 -> 8.1.18
Date: Wed, 02 Aug 2023 19:23:33 +0000
Message-ID: <246832.rc1282325915@nixpkgs.nixlore.dev>
In-Reply-To: <246832.patch.3ff313cda176@nixpkgs.nixlore.dev>
References: <246832@nixpkgs.nixlore.dev> <246832.patch.3ff313cda176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246832#discussion_r1282325915
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
> @@ -1,60 +1,66 @@
> [...]
> +  '';
> +
> +  preBuild = ''
> +    scons -C $CBANG_HOME
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/applications,share/feh-client}

```suggestion
    runHook preInstall

    mkdir -p $out/{bin,share/applications,share/feh-client}
```
