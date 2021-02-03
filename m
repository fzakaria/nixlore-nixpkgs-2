From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 19:18:13 +0000
Message-ID: <100655.c772754326@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772754326
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since our glibc already looks for `/etc/ld-nix.so.preload` maybe we should just change our cache to `/etc/ld-nix.so.cache` to match that.

edit: talked to some people, i really don't think it's a good idea to have a global `ld.so.cache` at all (it's a big impurity). if you need one, you should generate one and insert it into the steam fhsenv where it can be found.
