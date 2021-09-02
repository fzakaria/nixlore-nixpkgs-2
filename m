From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter macos: AttributeError: dlsym(RTLD_DEFAULT, GetMacOSStatusCommentString): symbol not found
Date: Thu, 02 Sep 2021 22:55:31 +0000
Message-ID: <136485.c912114728@nixpkgs.nixlore.dev>
In-Reply-To: <136485@nixpkgs.nixlore.dev>
References: <136485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136485#issuecomment-912114728
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs uses a macOS Catalina build server to build Python, which is the reason for this problem.

I submitted a patch to Python which was just merged 4 days ago: https://github.com/python/cpython/pull/27251

It probably hasn't made it into nixpkgs yet. The change was backported to Python 3.8, 3.9 and 3.10 - so it should also work with pkgs.python3 (Python 3.8 last time I checked).
