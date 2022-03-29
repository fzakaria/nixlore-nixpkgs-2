From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: pipe ninja output through cat in hooks
Date: Tue, 29 Mar 2022 20:13:21 +0000
Message-ID: <149810.c1082330196@nixpkgs.nixlore.dev>
In-Reply-To: <149810@nixpkgs.nixlore.dev>
References: <149810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149810#issuecomment-1082330196
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have found a problem with this. The piping into cat ignores the exitcode of ninja. So I built this: https://github.com/nagy/nixpkgs/commit/ff0db14d1afada216178893df8b73f2bcb3e087c

The PoC is in the commit message. I have not found a package where this is a problem, but if we ever rely on the `ninja*Phase`es alone to build a package, then errors may be ignored.

Does this need a pull request?
