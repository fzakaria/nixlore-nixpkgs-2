From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Fri, 04 Apr 2025 09:19:36 +0000
Message-ID: <259641.c2778047613@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2778047613
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This point was discussed in the PR adding the cosmic modules. The main issue is that XWayland, unless specified otherwise, is enabled by default in the pacakge. Then, we go ahead and disable it in the cosmic module to not clutter the PATH. The cosmic-comp package with XWayland disabled doesn't get built by Hydra because we're not consuming that package anywhere (yet). As @FliegendeWurst said, if we had a test, cosmic-comp without XWayland would be consumed and Hydra will build it. But we don't. I'm waiting on #395741 to get merged so that I can push 2 cosmic tests.

IMHO, that package override doesn't make any sense (at least not to me) but that's what was asked to get it merged so I changed it and now we have a cache miss for a package which requires a lot of resources for building locally.
