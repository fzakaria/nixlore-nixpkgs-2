From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: init a bunch of libraries for the MirageOS xen target
Date: Sun, 25 Apr 2021 11:18:33 +0000
Message-ID: <118066.c826307126@nixpkgs.nixlore.dev>
In-Reply-To: <118066@nixpkgs.nixlore.dev>
References: <118066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118066#issuecomment-826307126
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe, I've cleaned this up now: We don't need a new setup hook or the likes, we can just install the `.pc` file to its standard location in `$out/lib/pkgconfig`. This is probably the intention of `mirage-xen` anyways: From the `.pc` file I inferred that it assumes that dune's default `libdir` is used (which is `$prefix/lib`).
