From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Mon, 03 Oct 2022 12:48:41 +0000
Message-ID: <181764.c1265390954@nixpkgs.nixlore.dev>
In-Reply-To: <181764@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#issuecomment-1265390954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `pkgsStatic.libxcrypt` fails to configure, due to perl issues. `pkgsMusl.libxcrypt` works.

```
Can't locate Cwd.pm in @INC (you may need to install the Cwd module) (@INC contains: /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/5.36.0/x86_64-linux /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/5.36.0) at /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/5.36.0/FindBin.pm line 84.
BEGIN failed--compilation aborted at /nix/store/fgnv3x7yaavvy1kjvrjbd19qk7a1cwr8-perl-static-x86_64-unknown-linux-musl-5.36.0/lib/perl5/5.36.0/FindBin.pm line 84.
Compilation failed in require at ./build-aux/scripts/expand-selected-hashes line 24.
BEGIN failed--compilation aborted at ./build-aux/scripts/expand-selected-hashes line 24.
configure: error: bad value 'all' for --enable-hashes
