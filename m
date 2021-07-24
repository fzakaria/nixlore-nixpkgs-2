From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Sat, 24 Jul 2021 21:55:26 +0000
Message-ID: <129094.c886115760@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-886115760
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ydlr you're amazing for finding the commit. This is still on my todo list.

One comment about that commit, instead of `$(ls $lib)` we should definitely go for the glob `$lib/*`. The ls version would have a problem with files with spaces in them. This is also what the glob was made for in bash.

It seems the right fix to me. I'm happy to merge, but it would be good if some of the pleroma maintainers have time to test that pleroma runs properly (not only builds).
