From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: do not set HARECACHE on the setup hook
Date: Sat, 20 Aug 2022 16:28:41 +0000
Message-ID: <186146.c1221361303@nixpkgs.nixlore.dev>
In-Reply-To: <186146@nixpkgs.nixlore.dev>
References: <186146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186146#issuecomment-1221361303
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zseri the idea is good. However, I received a bug report and reproduced it.

When HARECACHE is set to a fixed location, like in the code before, it breaks nix-shell (or in my case `nix develop`) because it tries to write inside an inaccessible directory (maybe because NIX_BUILD_TOP is not set).

In order to provide a smooth experience, your idea of "conditional set" should work in both a package definition and a `nix-shell`. I will give it a try.
