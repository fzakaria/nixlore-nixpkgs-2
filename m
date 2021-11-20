From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Make msize larger to silence warning
Date: Sat, 20 Nov 2021 18:54:33 +0000
Message-ID: <142577.c974695453@nixpkgs.nixlore.dev>
In-Reply-To: <142577@nixpkgs.nixlore.dev>
References: <142577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-974695453
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing those results at all. On master, when setting `memorySize` to `1024`, I got the following run times:
- 374.78s
- 368.70s

With `msize` changed back to `16384`, I get these times instead:
- 359.16s
- 360.17s

I'm not seeing any hangs or other issues. However, the results with a lower `msize` are still slightly better. I'm not sure if any other tests perform better with a high `msize`, so reverting might still be a good idea.
