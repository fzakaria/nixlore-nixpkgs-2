From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sat, 02 Oct 2021 16:43:27 +0000
Message-ID: <140270.r769509456@nixpkgs.nixlore.dev>
In-Reply-To: <140270@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#pullrequestreview-769509456
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

propagatedBuildInputs is only for libs that coreboot needs to link successfully into a final executable. I don't think this is the case here. Also this probably breaks cross as git is in buildInputs and not in nativeBuildInputs. Maybe propagatedNativeBuildInputs could be used instead, but honestly I'm not sold on the overall idea. Many libs are meant to be used with pkg-config but I have never seen one propagate it.
