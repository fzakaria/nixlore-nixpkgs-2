From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GDB static compile
Date: Mon, 08 Aug 2022 18:40:49 +0000
Message-ID: <185598.c1208474963@nixpkgs.nixlore.dev>
In-Reply-To: <185598@nixpkgs.nixlore.dev>
References: <185598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185598#issuecomment-1208474963
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, I didn't realise that `--enable-static --disable-shared` were applied _even for non-static builds_.  That'd mean this PR would cause a mass rebuild, and have to go to staging.  I'd also want to look more into the history in that case and understand why they were added, if possible.

So with that in mind, maybe it would be better to drop the `--enable-static --disable-shared` commit from this PR again, and move it to a different PR where it can be investigated separately and target staging?
