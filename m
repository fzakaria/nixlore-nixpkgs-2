From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: init at 1.0.72
Date: Thu, 21 Jul 2022 18:44:07 +0000
Message-ID: <181339.rc927000734@nixpkgs.nixlore.dev>
In-Reply-To: <181339.rc926854467@nixpkgs.nixlore.dev>
References: <181339@nixpkgs.nixlore.dev> <181339.rc926854467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181339#discussion_r927000734
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxx-rs/default.nix b/pkgs/development/libraries/cxx-rs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "cxx";
> +    rev = version;
> +    sha256 = "sha256-+OumeLSgz8kLQKhEc3icCk1q+X+S7Xt+XtAlkx8iguU=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

When using `fetchCrate` the tests fail [and the author has declined to fix them](https://github.com/dtolnay/cxx/issues/1071).

However, the tests do pass when the source is checked out from git. While I can patch `Cargo.toml` in this way:

```
[patch.crates-io]
cxx-test-suite = { git = "https://github.com/dtolnay/cxx.git" }
```

it leads to a conflict in the dependency tree:

```
├── cxx-test-suite v0.0.0 (https://github.com/dtolnay/cxx.git#9e0d3680)
│   └── cxx v1.0.72 (https://github.com/dtolnay/cxx.git#9e0d3680)
│       ├── cxxbridge-macro v1.0.72 (proc-macro) (https://github.com/dtolnay/cxx.git#9e0d3680)
```

`cxx-test-suite` is being compiled against the version of `cxx` which exists in git, not the version in the current working directory. I have not figured out a way to address this. Any ideas?
