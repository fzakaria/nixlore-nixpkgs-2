From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cln: fix build on darwin
Date: Fri, 27 May 2022 22:39:31 +0000
Message-ID: <172921.c1140083987@nixpkgs.nixlore.dev>
In-Reply-To: <172921@nixpkgs.nixlore.dev>
References: <172921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172921#issuecomment-1140083987
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Propose we revert this because it doesn't _actually_ fix the problem and breaks darwin x86_64. This approach produces an empty output because it can't find any `Makefile` because autoconf/automake hasn't been run on the source. I'm also not sure what difference pulling the source from git would make.

Interestingly, the author has made several commits to master in the last few days related to ARM assembly, so it's possible some combination of those applied as patches might help things. Could also look to see if there were a way to disable ARM assembly, because reading the commit messages it looks rather like a work in progress.
