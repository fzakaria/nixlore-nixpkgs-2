From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Mon, 07 Aug 2023 17:36:29 +0000
Message-ID: <245527.rc1286197332@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1286197332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/capstone4.nix b/pkgs/development/python-modules/capstone/capstone4.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = lib.getVersion capstone_4;
> +
> +  src = capstone_4.src;
> +  sourceRoot = "source/bindings/python";
> +
> +  postPatch = ''
> +    ln -s ${capstone_4}/lib/libcapstone${stdenv.targetPlatform.extensions.sharedLibrary} prebuilt/
> +    ln -s ${capstone_4}/lib/libcapstone.a prebuilt/

```suggestion
    ln -s ${capstone_4}/lib/libcapstone${stdenv.targetPlatform.extensions.staticLibrary} prebuilt/
```
