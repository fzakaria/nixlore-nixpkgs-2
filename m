From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extra-container: init at 0.8
Date: Sun, 01 Nov 2020 15:05:31 +0000
Message-ID: <102354.rc515632903@nixpkgs.nixlore.dev>
In-Reply-To: <102354.patch.e02190a5d08e@nixpkgs.nixlore.dev>
References: <102354@nixpkgs.nixlore.dev> <102354.patch.e02190a5d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102354#discussion_r515632903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/extra-container/default.nix b/pkgs/tools/virtualization/extra-container/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "12xqa11v583ajdv51g1833rxvrndmly9h4r62wc3llm8xs6k7ais";
> +  };
> +
> +  buildCommand = ''
> +    install -D $src/extra-container $out/bin/extra-container
> +    patchShebangs $out/bin

```suggestion
    patchShebangs $src/extra-container
    install -D $src/extra-container $out/bin/extra-container
```
