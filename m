From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Thu, 30 Dec 2021 22:20:05 +0000
Message-ID: <133431.c1003198894@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-1003198894
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I found a major blocker: `__nss_files_fopen` cannot be wrapped anymore as the way it's loaded is changed internally which affects the wrapper in `libfirewall`. Noticeable because `openssh`'s `checkPhase` is now broken which depends on it (didn't notice it earlier because this checkPhase was implemented somewhat recently).

However, `libfirewall` is used by a bunch of other things, so rather than removing the checkPhase again I'll try to find a workaround. Perhaps I'll get to it next week.
