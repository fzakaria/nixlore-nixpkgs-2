From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Mon, 06 Jun 2022 22:25:18 +0000
Message-ID: <97023.c1147995233@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-1147995233
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not having this is a layering violation, as `lib.mkRenamedOptionModule` and friends reference these options, that are implemented by NixOS and not exposed separately.

Encountered this again while working on the NixOS test framework https://github.com/NixOS/nixpkgs/pull/176557.
