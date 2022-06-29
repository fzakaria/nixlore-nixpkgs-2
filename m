From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitignoreSource` fails with `nix/master` with flakes due to "The path ~/.gitconfig can not be resolved in pure mode"
Date: Wed, 29 Jun 2022 09:09:36 +0000
Message-ID: <179172.c1169726343@nixpkgs.nixlore.dev>
In-Reply-To: <179172@nixpkgs.nixlore.dev>
References: <179172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179172#issuecomment-1169726343
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed that seems to be a consequence of https://github.com/NixOS/nix/pull/6698 . And an unintended one :/
Maybe it would be more sensible to make `~` resolve to a hardcoded path (`/` or `/homeless-shelter` like in the build sandbox) rather than fail
