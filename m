From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Wed, 07 Apr 2021 18:44:17 +0000
Message-ID: <115011.c815140267@nixpkgs.nixlore.dev>
In-Reply-To: <115011@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#issuecomment-815140267
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on my machine fails with
```
In src/version.cr:3:8

 3 | {{ `git describe --tags --always`.chomp.stringify }}
        ^
Error: error executing command: git describe --tags --always, got exit status 128

error: builder for '/nix/store/aszwsjwcvnpglh60379dn8s85kwxyaxy-kakoune-cr-0.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > Error target kcr failed to compile:
       > fatal: not a git repository (or any of the parent directories): .git
       > Showing last frame. Use --error-trace for full trace.
       >
       > In src/version.cr:3:8
       >
       >  3 | {{ `git describe --tags --always`.chomp.stringify }}
       >         ^
       > Error: error executing command: git describe --tags --always, got exit status 128
       >
       For full logs, run 'nix log /nix/store/aszwsjwcvnpglh60379dn8s85kwxyaxy-kakoune-cr-0.1.0.drv'.
```
i suppose the problem is the `not a git repository: .git` part, but I don't know what that's supposed to mean.
