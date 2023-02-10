From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk: init at 0.20.0
Date: Fri, 10 Feb 2023 18:41:49 +0000
Message-ID: <214481.c1426196928@nixpkgs.nixlore.dev>
In-Reply-To: <214481@nixpkgs.nixlore.dev>
References: <214481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214481#issuecomment-1426196928
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, actually I do have one suggestion.  Instead of creating an entirely new derivation for the newer `libpg_query`, I'd suggest either:

- trying to upgrade `libpg_query` if possible (preferred) and fixing downstream issues
- creating a `generic.nix` builder with shared logic for building `libpg_query` and then reference that to build all available versions

  if you search `nixpkgs` for `generic.nix` you'll see several examples of how to do this
