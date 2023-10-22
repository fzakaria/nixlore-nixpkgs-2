From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Sun, 22 Oct 2023 08:31:30 +0000
Message-ID: <253713.c1774031599@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1774031599
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the native bootstrap-files is failing to build
https://github.com/NixOS/nixpkgs/pull/258032
Would fix it but I don't know if it's the correct way
(A cross job should be added for it, but it'll still fail)

One of the cross bootstrap-files is failing to build
 
`nix build --impure --expr 'with import ./pkgs/top-level/release-cross.nix {supportedSystems = [builtins.currentSystem];}; builtins.mapAttrs (k: v: v.bootstrapFiles.bootstrapTools) bootstrapTools'`

Fails at the check phase of `diffutils-x86_64-unknown-linux-musl`
