From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: cleaned up iconv dependencies of inputs to synthpop
Date: Thu, 02 Feb 2023 00:59:58 +0000
Message-ID: <212539.c1412994892@nixpkgs.nixlore.dev>
In-Reply-To: <212539@nixpkgs.nixlore.dev>
References: <212539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212539#issuecomment-1412994892
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an x86_64-darwin machine to test on, sorry. Upon closer inspection of my error log, it looks like it's actually synthpop's dependency libcoin that's failing so the buildInput should really be for it if we keep it at the package level.

That said, I think you may be right about adding iconv as a general builder on all darwin systems, including x86_64. Some googling turned up [this post](https://stackoverflow.com/questions/57734434/libiconv-or-iconv-undefined-symbol-on-mac-osx), which suggests the issue is common on all darwin systems.
