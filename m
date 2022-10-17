From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: init at 0.2.0
Date: Mon, 17 Oct 2022 11:42:44 +0000
Message-ID: <195221.c1280727129@nixpkgs.nixlore.dev>
In-Reply-To: <195221@nixpkgs.nixlore.dev>
References: <195221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195221#issuecomment-1280727129
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Also when splitting it probably nice to namespace them like pkgs.catpuccin-cursors.frappe-blue or something like that right?

Sure, that should work. You could have one function with two parameters underlying those derivations. It looks like upstream’s Makefile isn’t readily modular like that, though. It just calls out to `build.sh` and builds everything in one go. However, it should still be possible to build all the variants in one go in one big derivation, but then copy parts of the output into separate derivations.
