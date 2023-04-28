From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime text 4: cannot save files that require sudo (gksudo and pkexec not found)
Date: Fri, 28 Apr 2023 16:46:52 +0000
Message-ID: <224074.c1527822874@nixpkgs.nixlore.dev>
In-Reply-To: <224074@nixpkgs.nixlore.dev>
References: <224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224074#issuecomment-1527822874
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is now doing `stat("pkexec")`, which of course will fail. We will either need to [convince upstream](https://github.com/sublimehq/sublime_text/issues/3502), or [go back to using libredirect](https://github.com/NixOS/nixpkgs/pull/124334#issuecomment-847831437).
