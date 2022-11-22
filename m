From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"lib/trivial:_fix_'error:_cannot_decode_?= =?utf-8?q?virtual_path_'/nix/sto=E2=80=A6?=
Date: Tue, 22 Nov 2022 17:58:23 +0000
Message-ID: <202370.c1324050986@nixpkgs.nixlore.dev>
In-Reply-To: <202370@nixpkgs.nixlore.dev>
References: <202370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202370#issuecomment-1324050986
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether the use of nixpkgs as a submodule should count as a blocker - is that a use case that we actually support?

The code that broke was there specifically to support fetching the nixpkgs git revision from a submodule, so yes, it has certainly been a supported use case.

> The use of `toString <path>` is undesirable for performance reasons (it causes an unneeded copy of Nixpkgs to the Nix store)

In this case, it seems `toString` was used to get the real path to `.git` and avoid copying the whole repo to the nix store.
