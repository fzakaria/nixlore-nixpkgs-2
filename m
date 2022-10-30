From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2211: document nsncd option
Date: Sun, 30 Oct 2022 12:35:01 +0000
Message-ID: <197986.c1296247222@nixpkgs.nixlore.dev>
In-Reply-To: <197986@nixpkgs.nixlore.dev>
References: <197986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197986#issuecomment-1296247222
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nscd` file socket is about /dispatching/ the NSS request to a daemon on the system, which takes care of `dlopen()`ing a working NSS module into its own memory.

glibc-nscd also had a generic not-very-smart cache for the requests it previously replied to, which caused various problems. `nsncd` avoids these by not doing any caching on its own on that layer, and really just acting as a NSS lookup dispatcher.

Regular distros usually don't run nscd or nsncd so binaries load NSS modules directly. I assume these NSS modules still have their own caches, and honor DNS TTL there.

With nsncd in the mix, this inside-each-nss-module kind of caching would still be present.
