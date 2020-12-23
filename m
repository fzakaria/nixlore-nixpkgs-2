From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwig-studio3: 3.2.8 -> 3.3
Date: Wed, 23 Dec 2020 14:09:30 +0000
Message-ID: <106460.c750316276@nixpkgs.nixlore.dev>
In-Reply-To: <106460@nixpkgs.nixlore.dev>
References: <106460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106460#issuecomment-750316276
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to bump to 3.3.1 while I was at it, there are several issues, build fails because of the libxkbcommon trick in bitwig-studio1. libxkbcommon.so is now dynamically linked, and the postFxup phase is not needed anymore. Once this is changed, the build succeeds but it cannot start the audio engine. BitwigStudioEngine seg faults and ldd BitwigStudioEngine does not report anything. My guess is that thy bumped alsa-libs to 1.2.4, I'm trying to upgrade now. Keep tuned...
