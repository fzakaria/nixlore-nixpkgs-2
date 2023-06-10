From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for Darwin stdenv LLVM update
Date: Sat, 10 Jun 2023 22:08:44 +0000
Message-ID: <234710.c1585829147@nixpkgs.nixlore.dev>
In-Reply-To: <234710@nixpkgs.nixlore.dev>
References: <234710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234710#issuecomment-1585829147
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode it's a long shot, but is [NixOS/nix#6516](https://github.com/NixOS/nix/issues/6516) related to your bad file descriptor error? Only relevant if you're testing in CA mode.

Unfortunately, probably not. CA mode doesn’t even work on aarch64-darwin. #178280 might be related. I haven’t really dug into it too deeply because I can restart the build when it happens. That’s not good for a final PR, but it lets me get everything else building before I try to dig into root causes. The big difference for me compared to NixOS/nix#6516 is it’s always the same FD (63). Bash’s process substitution starts counting at 63, which is why I believe cc-wrapper is involved. The question is why the FD doesn’t live long enough and what is trying to read it once it’s gone.
