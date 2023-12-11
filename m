From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Mon, 11 Dec 2023 21:12:35 +0000
Message-ID: <256956.c1850895872@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-1850895872
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not had time to look at this at all yet, but figured I would jot down a note that I hit the following error building on `x86_64-darwin`:
```
error: builder for '/nix/store/jd7bhp58khf973rj2xagvny6zwv434hn-swift-5.9.drv' failed with exit code 1;
       last 10 log lines:
       > In file included from /private/tmp/nix-build-swift-5.9.drv-0/src/swift/include/swift/Frontend/Frontend.h:22:
       > In file included from /private/tmp/nix-build-swift-5.9.drv-0/src/swift/include/swift/AST/DiagnosticEngine.h:21:
       > In file included from /private/tmp/nix-build-swift-5.9.drv-0/src/swift/include/swift/AST/ActorIsolation.h:19:
       > In file included from /private/tmp/nix-build-swift-5.9.drv-0/src/swift/include/swift/AST/Type.h:23:
       > In file included from /private/tmp/nix-build-swift-5.9.drv-0/src/swift/include/swift/AST/LayoutConstraint.h:22:
       > /private/tmp/nix-build-swift-5.9.drv-0/src/swift/include/swift/AST/PrintOptions.h:585:33: warning: '\c' command has no word arguments, expected 1 [-Wdocumentation]
       >   /// Whether or not to print \c @attached(extension) attributes on
       >                               ~~^
       > 1 warning generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix-store -l /nix/store/jd7bhp58khf973rj2xagvny6zwv434hn-swift-5.9.drv'.
error: 1 dependencies of derivation '/nix/store/jrzlc42q94ckg1bf02j5zqppyddziqg8-swift-wrapper-5.9.drv' failed to build
```
