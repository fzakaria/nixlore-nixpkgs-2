From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa-mem2: init at version 2.2.1
Date: Tue, 22 Aug 2023 04:52:31 +0000
Message-ID: <248172.rc1300904337@nixpkgs.nixlore.dev>
In-Reply-To: <248172.patch.556dac072591@nixpkgs.nixlore.dev>
References: <248172@nixpkgs.nixlore.dev> <248172.patch.556dac072591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248172#discussion_r1300904337
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    fetchSubmodules = true;
> +    hash = "sha256-1AYSn7nBrDwbX7oSrdEoa1d3t6xzwKnA0S87Y/XeXJg=";
> +  };
> +
> +  buildInputs = [ zlib ];
> +
> +  # see https://github.com/bwa-mem2/bwa-mem2/issues/93
> +  preConfigure = lib.optionalString stdenv.isDarwin ''

```suggestion
  postPatch = lib.optionalString stdenv.isDarwin ''
```
I think this is some kind of patch, so postPatch is a good choice.
