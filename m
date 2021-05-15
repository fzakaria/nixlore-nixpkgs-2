From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: signal-desktop on darwin
Date: Sat, 15 May 2021 19:47:08 +0000
Message-ID: <122256.c841714964@nixpkgs.nixlore.dev>
In-Reply-To: <122256@nixpkgs.nixlore.dev>
References: <122256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122256#issuecomment-841714964
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my late reply to this.

> My first instinct was to start a new file alongside linux.

Personally I'd prefer that (putting it into a new file) as this currently seems to only reuse `meta` (and `pname` :D). That way it should be much easier to understand / look at the code and the diff would be smaller. It could also make sense to have a `default.nix` or `generic.nix` with `version` (ideally both packages would always have the same version), `sha256{Linux,Darwin}`, and `meta` and the rest in `linux.nix` and `darwin.nix`.
**Edit**: Oh and forgot to ask: Would you be willing to maintain the Darwin package (i.e. testing updates, responding to issues, and being listed in meta.maintainers). I cannot do any testing on Darwin so we'd definitely would need someone else to look after the Darwin package.

Not sure though if there are any existing patterns for this in Nixpkgs and how other contributors feel about this.
