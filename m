From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: init a bunch of libraries for the MirageOS xen target
Date: Wed, 21 Apr 2021 20:47:37 +0000
Message-ID: <118066.c824347552@nixpkgs.nixlore.dev>
In-Reply-To: <118066@nixpkgs.nixlore.dev>
References: <118066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118066#issuecomment-824347552
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t understand why the `PKG_CONFIG_PATH` environment variable is set within the `findlib` hook: the two things look unrelated.

The location of the .pc files is OCaml-specific unfortunately, but I don't think we'll need this in the long term (since MirageOS 4 promises to get rid of pkg-config), so I think I'll move it into an `ocamlPkgConfigHook` package, so we don't have to have it everywhere (and removing it doesn't trigger a huge rebuild).
