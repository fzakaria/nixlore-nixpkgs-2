From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Thu, 11 Feb 2021 19:05:39 +0000
Message-ID: <112764.c777719283@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-777719283
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was chatting with @grahamc about this and we weren't exactly sure what you meant - @Mic92 what specific/extra steps would you recommend? Thanks!

We had this issue (at least) twice before, where there was a change invalidated all `cargoSha256` attributes. This is a problem for third-party repositories:

- Their existing hashes are invalidated when packages are built against nixpkgs-unstable/master.
- Repositories that target both nixpkgs 20.09 and nixpkgs-stable, need two `cargoSha256`s, conditional on nixpkgs <= 20.09 and later.
