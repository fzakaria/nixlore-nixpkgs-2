From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencolorio: 2.0.2 -> 2.1.2
Date: Sun, 11 Sep 2022 15:08:32 +0000
Message-ID: <182695.c1242984584@nixpkgs.nixlore.dev>
In-Reply-To: <182695@nixpkgs.nixlore.dev>
References: <182695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182695#issuecomment-1242984584
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The immediate failure I've fixed by adding a patch reverting https://github.com/AcademySoftwareFoundation/OpenColorIO/commit/48bab7c643ed8d108524d718e5038d836f906682 - presumably our darwin x86_64 macos SDK doesn't support this `-hidden-l` flag, but that reveals the larger problem that 2.1.2 wants to enable Metal support, which I assume our old SDK doesn't support.
