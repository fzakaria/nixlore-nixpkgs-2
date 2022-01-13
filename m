From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamrt copy of libcurl-gnutls.so.4 segfaults when used in steam fhs-env
Date: Thu, 13 Jan 2022 06:47:54 +0000
Message-ID: <154479.c1011844391@nixpkgs.nixlore.dev>
In-Reply-To: <154479@nixpkgs.nixlore.dev>
References: <154479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154479#issuecomment-1011844391
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Comments](https://gitlab.steamos.cloud/steamrt/steamlinuxruntime/-/blob/master/runtimes/scout-on-soldier/scout-on-soldier-entry-point-v2#L174-206)/[Issues](https://gitlab.steamos.cloud/steamrt/steamrt/-/merge_requests/132) make it look like curl in the steam runtime needs more than just building from source + gnutls. Just dropping 'curl.out' into the fhs-env definition will likely just break a different set of things.

Only way forward looks to be getting gdb debugging working for the library without stripped debug symbols. The current version of steamrt can be found https://repo.steampowered.com/steamrt-images-scout/snapshots/0.20211102.0/. ([instructions](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/debug-symbols.md)).
