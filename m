From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Tue, 23 May 2023 21:34:47 +0000
Message-ID: <231384.c1560151770@nixpkgs.nixlore.dev>
In-Reply-To: <231384@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#issuecomment-1560151770
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it also doesn't like
```nix
cargoDeps = rustPlatform.importCargoLock {
    lockFile = src + "/Cargo.lock";
};
```

if `lockFile` is in the source repo.

The latest changes are working on my local machine (tested with `nix-env -qaP --out-path -f default.nix --show-trace`).
