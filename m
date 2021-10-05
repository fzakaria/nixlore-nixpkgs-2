From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: remove vendoring using builtin capabilities
Date: Tue, 05 Oct 2021 18:18:15 +0000
Message-ID: <140612.c934652533@nixpkgs.nixlore.dev>
In-Reply-To: <140612@nixpkgs.nixlore.dev>
References: <140612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140612#issuecomment-934652533
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a serious performance difference by merely adjusting compilation flags on this particular implementation. Being an interpreter and a REPL by design, I think it does not suffer from sub-optimization.

Also, I am a bit concerned about aggressive optimization. Sometimes a compiler with aggressive optimization can change the language. Obscure things like "treating infinite loops as unreachable code" etc.
Remember GCC complains a lot with the code style of this program. An aggressive optimization can take obscure decisions on these places.

If by anything, the end user can always `override`.
