From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coq=5F8=5F13:_init_at_8.13+=CE=B21?=
Date: Fri, 11 Dec 2020 09:25:54 +0000
Message-ID: <106427.c743080465@nixpkgs.nixlore.dev>
In-Reply-To: <106427@nixpkgs.nixlore.dev>
References: <106427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106427#issuecomment-743080465
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terraform is probably not the best comparison because it's not a language compiler. In nixpkgs, language compilers tend to have many more versions than 3. I gave the OCaml example (with its 13 versions) because this is the example I know the most, but I'd be interested in other examples. Python for instance has 2.7, 3.6, 3.7, 3.8, 3.9.

It seems like a reasonable strategy to drop very old versions (especially when they become a hassle to maintain) but to keep a whole range between the oldest supported and the latest version. Patch-level releases are indeed probably not useful, but not a problem either if they only add one line with a `sha256` to the derivation and nothing else (in particular, they are not exported to the package list).

Another aspect to take into consideration is the release frequency and the level of compatibility between releases. In the case of Coq, major releases are frequent (every 6 months) and introduce incompatibilities (although not as many as before) that tend to require an update of the packages that depend on Coq.
