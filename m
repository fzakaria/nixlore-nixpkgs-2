From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build from source
Date: Wed, 02 Dec 2020 02:36:13 +0000
Message-ID: <105636.rc533856332@nixpkgs.nixlore.dev>
In-Reply-To: <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
References: <105636@nixpkgs.nixlore.dev> <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105636#discussion_r533856332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -13,58 +21,91 @@
> [...]
> +    }
> +  '';
>  
>    installPhase = ''
> -    mkdir -p "${pkg_path}"
> -    mkdir -p "${pkg_path}" "$out/share/applications"
> -    cp -a * "${pkg_path}"
> +    mkdir -p $out/{bin,share/applications,share/ghidra}

```suggestion
    mkdir -p $out/bin $out/share/applications $out/share/ghidra
```

This is easier to read while only marginally longer.
