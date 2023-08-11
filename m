From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.protobuf: fix build after updating protobuf to 3.23.4
Date: Fri, 11 Aug 2023 18:14:13 +0000
Message-ID: <248231.c1675185228@nixpkgs.nixlore.dev>
In-Reply-To: <248231@nixpkgs.nixlore.dev>
References: <248231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248231#issuecomment-1675185228
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a very good catch, thank you for pointing it out. I deleted the line unconditionally (from some brief research, it seems like only really old compilers do not default to at least C++14), but we can exclude a compiler if we identify it defaults to an older version.

Verified that the build used to break with GCC and now it passes.
