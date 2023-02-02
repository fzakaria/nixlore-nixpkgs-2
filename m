From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross compiling extensions
Date: Thu, 02 Feb 2023 17:45:47 +0000
Message-ID: <202041.c1414130641@nixpkgs.nixlore.dev>
In-Reply-To: <202041@nixpkgs.nixlore.dev>
References: <202041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202041#issuecomment-1414130641
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devwout you are right. My first patch was correct but than it broke when I took over @Artturin suggestion. I was not properly testing this version if fallbacks, but it would keep building my code because CC was set for my cases. https://github.com/NixOS/nixpkgs/pull/214223 now has a proper test for both cases. However I would not recommend you running any `gem install` without being in a nix-shell (which sets CC). Yes it might work for some cases but there are also many other important environment variables that `nix-shell` will set up. Especially if you depend on third-party libraries.
