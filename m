From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tests.cc-wrapper: run on more compilers
Date: Thu, 07 Sep 2023 01:06:22 +0000
Message-ID: <253752.rc1317967084@nixpkgs.nixlore.dev>
In-Reply-To: <253752.patch.8d650ed2294e@nixpkgs.nixlore.dev>
References: <253752@nixpkgs.nixlore.dev> <253752.patch.8d650ed2294e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253752#discussion_r1317967084
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix

None of the `jobs.tests` are run here because of https://github.com/nixos/nixpkgs/commit/36587a587ab191eddd868179d63c82cdd5dee21b

There's a useful snippet in the comments if we want to run these
```nix
      tests = forAllSystems
        (system:
          let pkgs = pkgsFor system; in
          pkgs.callPackages ../test {});
```
