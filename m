From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bottles: cleanup"
Date: Wed, 20 Apr 2022 21:27:01 +0000
Message-ID: <169480.c1104470624@nixpkgs.nixlore.dev>
In-Reply-To: <169480@nixpkgs.nixlore.dev>
References: <169480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169480#issuecomment-1104470624
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitUpdater` could be used. (examples [1](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/tools/backup/stenc/default.nix#L21), [2](https://github.com/NixOS/nixpkgs/blob/1ffba9f2f683063c2b14c9f4d12c55ad5f4ed887/pkgs/applications/audio/furnace/default.nix#L82-L85))

```nix
passthru.updateScript = gitUpdater {
  inherit pname version;
  url = "https://github.com/bottlesdevs/bottles.git";
};
```

(Explicit url is required because `fetchFromGitHub` by default fetches a tarball instead of via git)
