From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Thu, 11 May 2023 01:28:38 +0000
Message-ID: <225191.c1543044753@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1543044753
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ada might still be required. Otherwise some platforms stay in the dark until DRM+GPU kernel drivers take ownership of fb. With coreboot libgfxinit (which requires ada/gnat) a bootsplash can be showed within milliseconds until DRM+GPU takes over fb to provide proper fbwhiptail support. Otherwise leaving users in the dark for now around 8 to 10 seconds, depending of much stuff is inside of the spi chip and the speed in which that content can be read from spi (reading payload from spi up to jumping into it takes 6-8 seconds deonding if its size on older platforms at 50mhz) to a full fledged recovery environment userland (2 seconds).

Alternatives are evaluated, but gnat support should not be excluded, at least in the transition.

Details https://github.com/osresearch/heads/pull/1381#issuecomment-1542610357
