From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Wed, 09 Aug 2023 04:56:48 +0000
Message-ID: <231989.rc1287935380@nixpkgs.nixlore.dev>
In-Reply-To: <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1287935380
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpib-ctypes/default.nix b/pkgs/development/python-modules/gpib-ctypes/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pytestCheckHook
> +    pytest-runner
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace gpib_ctypes/gpib/gpib.py \
> +      --replace "libnames = [filename] if filename else ['libgpib.so.0', 'gpib-32.so']" \
> +      "libnames = [filename] if filename else ['${linux-gpib}/lib/libgpib.so.0', 'libgpib.so.0', 'gpib-32.so']"

There are other ways, such as using `os.add_dll_directory`, but I think this is OK.

```suggestion
    substituteInPlace gpib_ctypes/gpib/gpib.py \
      --replace "libgpib.so.0" "${linux-gpib}/lib/libgpib.so.0"
```
I think it could be simpler.
