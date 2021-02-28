From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sun, 28 Feb 2021 21:47:18 +0000
Message-ID: <114628.rc584366172@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r584366172
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "jart";
> +    repo = "cosmopolitan";
> +    rev = "94afa982c35d4322999b5591f6d41d5cfc3f19a5";
> +    sha256 = "sha256-LaXkFMoArg5LUw4AdyhOqxzSJLdQCwHVBK2+lXVmxuI=";
> +  };
> +
> +  postPatch = ''
> +    sed -i -e "s|/usr/bin/env bash|/bin/sh|" build/findtmp

```suggestion
    patchShebangs build/
```
tiny nitpick, that way we should never have to worry about those again. Apart from that LGTM.

For the record, there does not appear to be a `/usr/bin/env` in the sandbox.
