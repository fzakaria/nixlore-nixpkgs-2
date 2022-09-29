From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Thu, 29 Sep 2022 20:45:32 +0000
Message-ID: <192671.c1262795356@nixpkgs.nixlore.dev>
In-Reply-To: <192671@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#issuecomment-1262795356
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite. If you want to execute it as if it were in the PATH, doas restricts where that PATH can look. e.g. if you had `/nix/store/0h73sj1n8hzc6fs36cjvsvcvz3av7n47-bash-interactive-5.1-p16/bin` in doas's "safe" PATH, you'd be able to run `doas bash`. If it wasn't in there, and it wasn't in any of the other "safe" PATH directories, you'd have to run `doas /nix/store/0h73sj1n8hzc6fs36cjvsvcvz3av7n47-bash-interactive-5.1-p16/bin/bash`; in other words, `doas bash` will only work if it can look up the binary in one of the "safe" PATH directories. It just restricts the PATH lookup to the standard paths that most FHS distros use (which is why we have to patch the allowed directories ever-so-slightly).

Essentially, it protects against a malicious script / binary setting your PATH to `/tmp/MY_MALICIOUS_PROGRAM_THAT_NEEDS_ROOT/bin:/run/wrappers/bin:.....` and having the malicious binary named `bash` -- `doas bash` is then hijacked by their binary, instead of the expected binary.

At least, that's my understanding of how it works; hopefully that helps.
