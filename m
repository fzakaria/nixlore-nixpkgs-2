From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: propose exporting headers to $out/usr/include
Date: Tue, 12 Jan 2021 12:22:52 +0000
Message-ID: <109078.c758621671@nixpkgs.nixlore.dev>
In-Reply-To: <109078@nixpkgs.nixlore.dev>
References: <109078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109078#issuecomment-758621671
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you symlink the old paths?

Yes we can. In fact all Makefiles shipped by apple opensource packages are written with `/usr` prefixed (private files with `/usr/local`). For each of them, we are either patching Makefile before build, or moving to upper level after.

Here is a solution that we keep the `/usr` prefix, and link `include -> usr/inculde` `lib -> usr/lib` to follow common rules.
