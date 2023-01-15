From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: include a substitutable copy of the manual
Date: Sun, 15 Jan 2023 21:30:06 +0000
Message-ID: <210966.c1383257742@nixpkgs.nixlore.dev>
In-Reply-To: <210966@nixpkgs.nixlore.dev>
References: <210966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210966#issuecomment-1383257742
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out we went in the completely wrong direction this is only a problem with the tests, not with the actual installer. :facepalm:

tests have a different modules tree, which is picked up by the manual build when options are referenced as `${options.module.something}`, adding a `nodes.<name>.` infix.
