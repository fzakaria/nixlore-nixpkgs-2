From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: Fix missing X11 libraries for Wayland build
Date: Tue, 19 Sep 2023 02:14:29 +0000
Message-ID: <255835.c1724730560@nixpkgs.nixlore.dev>
In-Reply-To: <255835@nixpkgs.nixlore.dev>
References: <255835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255835#issuecomment-1724730560
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode that's a good idea, a simple toggle is better than broken heuristics, I don't have a mac so I can't test any new logic, I did consider that the darwin builds provided their own x11 libraries which would maybe explain it, I'll try rewrite the logic later if including xorg based x11 libraries isn't going to break x11 support on darwin.

The Darwin builds use Cocoa and other native APIs in the Mac driver. Vulkan is implemented using MoltenVK.

If someone did enable `x11Support`, it would be fine to use the X.org libs from nixpkgs. The user would have to provide an X server since one isn’t provided by default. The normally recommended one is XQuarts. It would work but not as well as the native Mac driver (e.g., XQuartz doesn’t support Vulkan).
