From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mudlet: 4.12.0 -> 4.15.1
Date: Fri, 18 Feb 2022 17:48:04 +0000
Message-ID: <159587.c1044910281@nixpkgs.nixlore.dev>
In-Reply-To: <159587@nixpkgs.nixlore.dev>
References: <159587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159587#issuecomment-1044910281
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not an issue with the wrapper I think. The luasql module is properly loaded but `lua_isinteger` is defined only starting with Lua 5.3 and we are using Lua 5.1 [as recommended upstream](https://wiki.mudlet.org/w/Compiling_Mudlet#Building_with_multiple_versions_of_Lua).

This looks like an upstream issue in Avalon.

EDIT: can't find an issue already opened on mudlet repo but the problem is not with Mudlet itself anyway.
I'll go and merge the version bump! :)
