From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libxcrypt: Build only with strong hashes
Date: Mon, 13 Mar 2023 06:54:40 +0000
Message-ID: <220557.rc1133504179@nixpkgs.nixlore.dev>
In-Reply-To: <220557.rc1133318470@nixpkgs.nixlore.dev>
References: <220557@nixpkgs.nixlore.dev> <220557.rc1133318470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220557#discussion_r1133504179
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -18,6 +18,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `nixos-rebuild` now supports an extra `--specialisation` option that can be used to change specialisation for `switch` and `test` commands.
>  
> +- `libxcrypt`, the library providing the `crypt(3)` password hashing function, will be built without support for algorithms not flagged [`strong`](https://github.com/besser82/libxcrypt/blob/v4.4.33/lib/hashes.conf#L48). This affects the availability of password hashing algorithms used for the system login (`login(1)`, `passwd(1)`), but also Apache2 Basic-Auth, Samba, OpenLDAP, and [many other packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20libxcrypt&type=code).

Applied both recommendations. Thanks.
