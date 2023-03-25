From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] KDE Gear: 22.12 -> 23.04
Date: Sat, 25 Mar 2023 19:25:19 +0000
Message-ID: <221733.c1483902992@nixpkgs.nixlore.dev>
In-Reply-To: <221733@nixpkgs.nixlore.dev>
References: <221733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221733#issuecomment-1483902992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake issue is [CMP0027](https://cmake.org/cmake/help/latest/policy/CMP0027.html).  We could set CMake to use the old behaviour of just warning, but that is apparently liable to be removed in future CMake.  It sounds like the correct fix is to fix KPim5::PimTextEdit upstream so that it does not refer to that directory, since it doesn't install anything into it.  (Or, if it's supposed to install something into it, figure out why that's not happening.)
