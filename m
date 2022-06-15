From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_fetchurl_can=E2=80=98t_be_used_to_download_files_(like_the_?= =?utf-8?q?nix-index_database)_which_contain_hashes_in_the_closure_of_fetc?= =?utf-8?q?hurl?=
Date: Wed, 15 Jun 2022 11:24:38 +0000
Message-ID: <177660.c1156349975@nixpkgs.nixlore.dev>
In-Reply-To: <177660@nixpkgs.nixlore.dev>
References: <177660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177660#issuecomment-1156349975
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anyone has an idea how to work around this, please tell me

If you're OK with a fairly dirty workaround, you can `base64` (or even `rot13`) the output in `postFetch` (to hide the references) and have a (non fixed-output) wrapper that decodes it
