From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow use of "mac" as a pinentry flavor
Date: Sun, 02 Jul 2023 18:05:35 +0000
Message-ID: <240819.c1616755871@nixpkgs.nixlore.dev>
In-Reply-To: <240819@nixpkgs.nixlore.dev>
References: <240819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240819#issuecomment-1616755871
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for `pkgs.pinentry.flavors`, I don't think it's meant to represent all builds of pinentry available in Nixpkgs. The various pinentry flavors excluding `pinentry_mac` is built as part of a single derivation. It shares the source code, is built from the same build recipe in the same build job. But each flavor gets assigned a different path in the Nix store. What `pkgs.pinentry.flavors` represents is the build time configuration that's supplied to the build job.

`pkgs.pinentry_mac` is something entirely different. It uses a different source code, build recipe, and build job.
