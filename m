From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: undeterministic info pages
Date: Thu, 04 May 2023 12:20:17 +0000
Message-ID: <229470.c1534675409@nixpkgs.nixlore.dev>
In-Reply-To: <229470@nixpkgs.nixlore.dev>
References: <229470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229470#issuecomment-1534675409
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if `install-info` itself could be fixed to generate consistent `dir` files regardless of the registration order of `.info` files added to it. It feels like that would be the best place to fix it properly. No idea if `dir` structure allows an extension for such mode.

Looking closer, it looks like `install-info` *already* doesn't use the input order, but puts items in alphabetical order. The problem is the 'left' side is *missing* entries. I wonder if `install-info` supports multiple parallel processes trying to write to the same `dir`?
