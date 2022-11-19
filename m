From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitui: 0.21.0 -> 0.22.0
Date: Sat, 19 Nov 2022 19:13:57 +0000
Message-ID: <201950.c1320950352@nixpkgs.nixlore.dev>
In-Reply-To: <201950@nixpkgs.nixlore.dev>
References: <201950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201950#issuecomment-1320950352
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems to be breaking build on `aarch64-linux`:

```console
nix run --system aarch64-linux .#gitui -- --version
error: builder for '/nix/store/cms6i9vf2wiiklq54c2rzg3jz7mll6qj-gitui-0.22.0.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling ron v0.8.0
       >    Compiling syntect v5.0.0
       >    Compiling tui v0.19.0
       >    Compiling asyncgit v0.22.0 (/build/source/asyncgit)
       >    Compiling gitui v0.22.0 (/build/source)
       > error: linker `aarch64-linux-gnu-gcc` not found
       >   |
       >   = note: No such file or directory (os error 2)
       >
       > error: could not compile `gitui` due to previous error
       For full logs, run 'nix log /nix/store/cms6i9vf2wiiklq54c2rzg3jz7mll6qj-gitui-0.22.0.drv'.
```

Probably related to this change: https://github.com/extrawurst/gitui/commit/a172b184284f448819f74fa968ef3677c8d297d0#diff-f6009bd0d260464389ace37ab2f89adae993e1fa4a47f779e4c9859937005ced
