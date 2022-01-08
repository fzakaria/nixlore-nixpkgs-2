From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sat, 08 Jan 2022 23:22:30 +0000
Message-ID: <140774.c1008178743@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008178743
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess talking about this in detail on matrix nix Haskell channel and not brining that discussion back left out some details.

@hexagonal-sun the approach is good. You can keep all directives, just modify the `mkEnvOrReloc` call to just emit the EnvVar lookup. Then patch the install phase to remit a wrapper around the binary setting the absolute path for the data dir via the env var.
