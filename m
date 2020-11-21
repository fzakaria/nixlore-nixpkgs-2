From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 3.7.12 -> 4.0
Date: Sat, 21 Nov 2020 00:09:55 +0000
Message-ID: <104425.c731469763@nixpkgs.nixlore.dev>
In-Reply-To: <104425@nixpkgs.nixlore.dev>
References: <104425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104425#issuecomment-731469763
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns Thanks again!

- `test.nocpp2`: I'm not sure why this is failing. It's expecting file compression, but maybe the mac build doesn't support compression?
- `test.debug_prefix_map`: It looks like this can be fixed by adding `objdump`.
- `test.modules`: Hmm, it looks like there is a problem trying to link the C++ standard library, I'll look into this more.
- `test.upgrade`: It actually looks like it uses the correct path (`/home/user/Library/Caches/ccache`), but it's failing because it's expecting `/home/user/.cache/ccache`

I think we can just add `objdump` and then disable the other 3 tests for now.
