From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Sat, 03 Jul 2021 08:36:04 +0000
Message-ID: <128889.rc663337691@nixpkgs.nixlore.dev>
In-Reply-To: <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r663337691
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-yIkW6OCXhlHZ1jC8/yMAdJbSgY9K40POT2zWv6wYr5E=";
> +  };
> +
> +  buildInputs = [ tbb zlib openssl ];
> +  nativeBuildInputs = [ autoPatchelfHook clang_12 cmake git lld_12 xxHash ];
> +
> +  dontUseCmakeConfigure = true;
> +  EXTRA_LDFLAGS = "--ld-path=${lld_12}/bin/ld.lld";

```suggestion
  EXTRA_LDFLAGS = "--ld-path=${llvmPackages_latest.lld}/bin/ld.lld";
```
