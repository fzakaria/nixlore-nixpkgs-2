From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix buildVimPlugin to use pname instead of name
Date: Tue, 04 Oct 2022 21:07:08 +0000
Message-ID: <194065.c1267579422@nixpkgs.nixlore.dev>
In-Reply-To: <194065@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065#issuecomment-1267579422
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not ever say `version ? "unknown"`. I'm not aware of any precedent for that, and the use of a word means `lib.getName`/`lib.getVersion` when given `drv.name` will treat the `unknown` as part of the name.

See https://github.com/NixOS/nixpkgs/pull/194069#issuecomment-1267577047 on the other PR for another approach.
