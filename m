From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel is stuck
Date: Mon, 03 May 2021 08:33:06 +0000
Message-ID: <121576.c831111322@nixpkgs.nixlore.dev>
In-Reply-To: <121576@nixpkgs.nixlore.dev>
References: <121576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121576#issuecomment-831111322
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry. We've had a discussion about this on IRC. The pertinent bits are:

* Nix unstable had a bug where the Brotli compression would sometimes generate corrupt output for large files.
* This was fixed 10 days ago and the Hydra machines updated.
* ...but the Hydra queue runner was not restarted.
* As a result, the .ls NAR manifest files generated as part of uploading to the cache were sometimes being corrupted
* We finally managed to hit a case where we generated a file that was sufficiently broken that it broke generate-programs-index and caused it to segfault (inside nlohmann-json, no less)

The Hydra queue runner's been updated and I submitted a series of PRs (#121534, #121519) to change the problematic package's hash. Once https://hydra.nixos.org/build/142486441 (and its eval) completes we should be golden.
