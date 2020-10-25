From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces broken executables
Date: Sun, 25 Oct 2020 15:44:49 +0000
Message-ID: <101490.c716168311@nixpkgs.nixlore.dev>
In-Reply-To: <101490@nixpkgs.nixlore.dev>
References: <101490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101490#issuecomment-716168311
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fallocate` returns -1 and sets errno, but the error handling code in `output.cc` added in that binutils bug doesn't check errno. This keeps it from ever getting to the `ftruncate`. Probably not helped by `posix_fallocate` and `fallocate` having different error return conventions. Worse, glibc appears to be handling this differently.
