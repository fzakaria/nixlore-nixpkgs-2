From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: init at 1.0.27
Date: Mon, 13 Mar 2023 02:29:42 +0000
Message-ID: <220724.rc1133391358@nixpkgs.nixlore.dev>
In-Reply-To: <220724@nixpkgs.nixlore.dev>
References: <220724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220724#discussion_r1133391358
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wasm-tools/add-Cargo.lock.patch b/pkgs/tools/misc/wasm-tools/add-Cargo.lock.patch
> @@ -0,0 +1,2168 @@
> +diff --git a/Cargo.lock b/Cargo.lock

please vendor the `Cargo.lock` directly and use

```nix
{
  # ...
  cargoLock = {
    lockFile = ./Cargo.lock;
  };
  # ...
}
```

another option is to use the crate version, which has `Cargo.lock` but doesn't have submodules

```nix
fetchCrate {
  inherit pname version;
  hash = "sha256-2C1HT8B5AEWiv5sDJmXPpAPJ+3qGLYiHJLNmuooNElI=";
}
```
