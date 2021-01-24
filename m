From: "PeterZainzinger" <PeterZainzinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 11:52:48 +0000
Message-ID: <109477.c766335351@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#issuecomment-766335351
X-GitHub-Login: PeterZainzinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I see your point. I agree that it is outside of the scope of this PR, although I think we should try to fix it anyway is a we make a big change to this module.

I investigated a bit further, downloaded both tarballs (1.22.4 vs 1.22.5) and noticed that the 1.22.5 does not ship node_preamble in its .pub_cache/hosted/pub.dartlang.org directory. The version has not changed at all. 

The workaround is quite obvious, add the pub package as an source and copy it to cache. But that pretty hacky and maybe there are other packages that are missing as well...
