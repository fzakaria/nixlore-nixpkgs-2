From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beautifulsoup4: remove lxml dependency on Darwin
Date: Thu, 16 Sep 2021 19:05:48 +0000
Message-ID: <138059.c921167150@nixpkgs.nixlore.dev>
In-Reply-To: <138059@nixpkgs.nixlore.dev>
References: <138059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138059#issuecomment-921167150
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lxml` is [the recommended parser](https://www.crummy.com/software/BeautifulSoup/bs4/doc/#installing-a-parser) on Beautiful Soup's website and the only supported XML parser, so this would be a significant functionality downgrade, but it might be better to reduce functionality if adding dependencies to `libxml2` is considered undesirable. I think it would be preferable to just disable the libiconv-requiring Beautiful Soup tests rather than drop the dependency entirely if we don't want to support the full functionality, though.
