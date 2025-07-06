From: "mquinson" <mquinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: po4a on Darwin
Date: Sun, 06 Jul 2025 11:41:03 +0000
Message-ID: <236560.c3041348560@nixpkgs.nixlore.dev>
In-Reply-To: <236560@nixpkgs.nixlore.dev>
References: <236560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236560#issuecomment-3041348560
X-GitHub-Login: mquinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in https://github.com/mquinson/po4a/issues/580, the best way to work around variations of msginit and msgmerge in po4a tests is to extend the `$PODIFF` variable in `t/Testhelper.pm` This string is the list of arguments fed to `diff` while comparing whether the test produced the right po or pot file.

Here, we could add something along this (untested) line: `"-I# German translation for po"` or something.

A `--porcelain` flag to msginit and msgmerge as we have in git would be really really cool...
