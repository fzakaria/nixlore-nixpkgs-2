From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas: fails with a "doas: not installed setuid" error
Date: Tue, 29 Sep 2020 16:08:44 +0000
Message-ID: <99101.c700809365@nixpkgs.nixlore.dev>
In-Reply-To: <99101@nixpkgs.nixlore.dev>
References: <99101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99101#issuecomment-700809365
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because we can only suid the doas binary declaratively using `security.wrappers` -- you cannot use doas (or even sudo) from a nix-shell if they have not been wrapped by that NixOS module.

It is not possible (AFAIK) to install a suid binary to the store, which is why `security.wrappers` is necessary. To use doas, you need to enable the module (`security.doas.enable`), which sets up the wrapper for you.

Unfortunately, to the best of my knowledge, there's nothing that can be done to get a suid binary inside a nix-shell.
