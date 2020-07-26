From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: 14 -> 15
Date: Sun, 26 Jul 2020 10:13:45 +0000
Message-ID: <93895.c663969263@nixpkgs.nixlore.dev>
In-Reply-To: <93895@nixpkgs.nixlore.dev>
References: <93895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93895#issuecomment-663969263
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk it's probably a very rare edge case but why not? Will you submit a report or should I take care of it?

From the code it looks like it would make sense to change [this part](https://github.com/gokcehan/lf/blob/c937dab9e92e637a1eeb84565717198270c56eaa/os.go#L72). Especially the handling of `err != nil` (a few lines above) seems wrong (resulting in the segmentation fault). IMO it would be better to actually fallback to `$HOME` and `$USER` or just exit cleanly (we could also submit a PR).
