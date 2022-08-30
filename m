From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Tue, 30 Aug 2022 14:46:28 +0000
Message-ID: <183904.c1231771929@nixpkgs.nixlore.dev>
In-Reply-To: <183904@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#issuecomment-1231771929
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same `locale: not found` error. The detection in the initrd doesn't work at all because the locale command isn't installed into extra-utils (would be in `glibc.bin`). In addition, the snippet doesn't use `grep -q`, so the output string would be unnecessarily printed on the console.
