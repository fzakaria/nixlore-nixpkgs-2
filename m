From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build from source
Date: Wed, 02 Dec 2020 02:29:21 +0000
Message-ID: <105636.rc533854216@nixpkgs.nixlore.dev>
In-Reply-To: <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
References: <105636@nixpkgs.nixlore.dev> <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105636#discussion_r533854216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/bin.nix b/pkgs/tools/security/ghidra/bin.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  dontStrip = true;
> +
> +  installPhase = ''
> +    mkdir -p "${pkg_path}"
> +    mkdir -p "${pkg_path}" "$out/share/applications"
> +    cp -a * "${pkg_path}"

```suggestion
    cp -a . "${pkg_path}"
```

Isn't this the same with the difference that yours fails if the path contains 1024 chars of files?
