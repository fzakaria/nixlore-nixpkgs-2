From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package is missing a runtime dependency on libseccomp
Date: Mon, 26 Oct 2020 05:51:19 +0000
Message-ID: <101734.c716320430@nixpkgs.nixlore.dev>
In-Reply-To: <101734@nixpkgs.nixlore.dev>
References: <101734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101734#issuecomment-716320430
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about this a little more, there's another pretty easy option. If we just put an uncompressed reference in a text file somewhere, that solves things. We already have the binary dependencies that are packaged into the big k3s binary separated into their own derivations, so leaving behind a reference to those store paths in a text file is both really easy, and solves this in a pretty nix-like way. I'll make a PR for that solution, because it seems both really easy, and like it fits the nix model pretty well!
