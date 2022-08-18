From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: superTux error while loading shared libraries: libSM.so.6
Date: Thu, 18 Aug 2022 07:00:07 +0000
Message-ID: <185076.c1219109592@nixpkgs.nixlore.dev>
In-Reply-To: <185076@nixpkgs.nixlore.dev>
References: <185076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185076#issuecomment-1219109592
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library (among other X ones) are not declared, my guess would be they used to be propagated from one of the build inputs but not anymore.  The fix would be to include these libraries conditionally on X.  I suggest you try to do it yourself, but if you don't feel like it I'll take a look at the weekend.  We'll need someone to test on Wayland too.
