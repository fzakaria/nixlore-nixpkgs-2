From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Wed, 04 Jan 2023 02:15:23 +0000
Message-ID: <208299.c1370413116@nixpkgs.nixlore.dev>
In-Reply-To: <208299@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#issuecomment-1370413116
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello ! This PR looks really really nice, however it doesn't tackle all the problem we can encounter with the dokuwiki packaging for nixos. Especially the test don't load the css from the template (mainly iirc because the bootstrap template needs to source files from dokuwiki (there are some `../` imports somewhere in the source code of the template).

Steps to see it :
```
nix-build -A nixosTests.dokuwiki.driverInteractive
QEMU_NET_OPTS="hostfwd=tcp::8888-:80" ./result/bin/nixos-test-driver
```
Then start one vm in the repl (eg : `dokuwiki_nginx.start()`) and browse `127.0.0.1:8888` on your favorite web browser

It could be really nice if this PR also address this problem but I also understand that it is not trivial. When I thought to it several month ago I went into two possible solutions (with the help of @RaitoBezarius ) :
 - Creating a new derivation with everything packaged together (creating a `withTemplate` function that return the right derivation that vendors everything)
 - Patching the template to get the dokuwiki path at runtime through an environment variable (I believe this is quite dirty)

I also may find the motivation to do it now that the main refactoring work is done
