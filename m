From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [backport release-20.09] ghcjs 8.10.7: init
Date: Thu, 23 Sep 2021 08:12:33 +0000
Message-ID: <139060.c925594328@nixpkgs.nixlore.dev>
In-Reply-To: <139060@nixpkgs.nixlore.dev>
References: <139060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139060#issuecomment-925594328
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 20.09 the builds are completely broken, but I agree that changing the old behavior should not happen with the backport of the ghcjs 8.10.

```
src/GhcUtil.hs:15:1: error:
    Could not find module ‘MonadUtils’
    Use -v to see a list of the files searched for.
   |
15 | import           MonadUtils (liftIO)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
checking for ANSI C header files... yes

builder for '/nix/store/55i5cahi8h92zv6901bm05pgldhp9bf1-doctest-0.16.3.drv' failed with exit code 1
cannot build derivation '/nix/store/7jacjc0q237brm1qa4l918i5l9jaa088-comonad-5.0.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/43606h1fwcm1ghk0mz9acj4fvih55556-bifunctors-5.5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7byvdkgcg0qj7rid54d3m768j3305i6b-assoc-1.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ygfhn4bdbhyynafz8f4ydiin1mmz4jsq-these-1.1.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yzs6gnzibn9rb2b8f9nbfzcdy7d9blay-quickcheck-instances-0.3.23.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nl6fwjlf0wpv2wk4m6x78x82grh5s8b0-aeson-1.4.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/58kxwwdij4hby0fhdbw7rzc051ffb6y8-ghcjs-base-0.2.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/58kxwwdij4hby0fhdbw7rzc051ffb6y8-ghcjs-base-0.2.0.0.drv' failed
```
