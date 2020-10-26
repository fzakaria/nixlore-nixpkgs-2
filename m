From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3.pkgs.maturin: PEP 517 build backend
Date: Mon, 26 Oct 2020 18:16:05 +0000
Message-ID: <101771.rc512172139@nixpkgs.nixlore.dev>
In-Reply-To: <101771.rc512127339@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev> <101771.rc512127339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771#discussion_r512172139
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    description = "Fast, correct Python JSON library supporting dataclasses, datetimes, and numpy";
> +    license = with lib.licenses; [ 
> +      asl20
> +      mit
> +    ];
> +    homepage = "https://github.com/ijl/orjson";
> +    broken = true; # Requires rust nightly

orjson's Cargo.toml:
```
[dependencies]
associative-cache = { version = "1" }
bytecount = { path = "./bytecount", default_features = false, features = ["generic-simd", "runtime-dispatch-simd"] }
encoding_rs = { path = "./encoding_rs", default_features = false, features = ["simd-accel"] }
inlinable_string = { version = "0.1" }
itoa = { version = "0.4", default_features = false }
once_cell = { version = "1", default_features = false }
pyo3 = { version = "0.12", default_features = false, features = ["extension-module"]}
ryu = { version = "1" }
serde = { version = "1", default_features = false }
serde_json = { path = "./json", default_features = false, features = ["std"] }
smallvec = { version = "1", default_features = false, features = ["const_generics", "union", "specialization", "write"] }
wyhash = { version = "0.4" }
```

I think it would, yes :)
Honestly they'd all reqiure at least pyo3 so it's unrealistic without; that's the reason I ended up using buildRustPackage instead of the python variant for ankirspy. I haven't looked at how to mix & match both, kind of lost motivation now I've seen this requires (and will keep requiring for the foreseeable future) nightly :/
