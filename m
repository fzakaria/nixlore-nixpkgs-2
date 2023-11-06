From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: take extraPlugins packageset from package option
Date: Mon, 06 Nov 2023 23:03:23 +0000
Message-ID: <257503.c1797001399@nixpkgs.nixlore.dev>
In-Reply-To: <257503@nixpkgs.nixlore.dev>
References: <257503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257503#issuecomment-1797001399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This if open since a month and almost as long approved.

Especially with the move to postgres 15 by default, people will probably occasionally load plugins for older postgres versions which will just crash it. I don't think we have code to detect that, so it is more of a bug fix to prevent people from doing stupid things.

Also in a scenario where people don't upgrade for some reason, it would now be thoughtless and wouldn't require to match the brains anymore.

Also this unlocks painless updates with extensions installed as they need to be present in the old and new postgres.
