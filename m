From: "AurelienRichez" <AurelienRichez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk21, openjfx21: init at 21
Date: Tue, 03 Oct 2023 16:14:05 +0000
Message-ID: <258507.r1654968447@nixpkgs.nixlore.dev>
In-Reply-To: <258507@nixpkgs.nixlore.dev>
References: <258507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258507#pullrequestreview-1654968447
X-GitHub-Login: AurelienRichez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad someone started working on this. I was actually considering opening a PR on nixpkgs so I might as well share my findings here if that can help. I could try it out on macos intel (but not M1/M2).

About the patches, both bit of code have been modified:

- fix-java-home-jdk10: https://github.com/openjdk/jdk21u/blob/b12961d94d71c2a06dc1e44ae9c46aaec817e863/src/hotspot/os/linux/os_linux.cpp#L2610-L2617 . The `NULL` was replace by `nullptr`. So we could create a new patch but it's not clear to me what's is the original purpose and if it's still needed today.
- FixNullPtrCast: https://github.com/openjdk/jdk21u/blob/b12961d94d71c2a06dc1e44ae9c46aaec817e863/src/hotspot/cpu/aarch64/interpreterRT_aarch64.cpp#L270: looks like the change from the patch was applied in upstream so no need for that one anymore
