From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.8.1 -> 5.8.7
Date: Sun, 06 Sep 2020 09:49:18 +0000
Message-ID: <97038.c687742359@nixpkgs.nixlore.dev>
In-Reply-To: <97038@nixpkgs.nixlore.dev>
References: <97038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97038#issuecomment-687742359
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is there a trivial way of doing that?

Hmm. A more efficient way is to take the list, replace the start-of-line with «nix-build --no-out-link '<nixpkgs>' -A », the end-of-line with « >> /tmp/zen-paths.log» and see if there is any output file in the log.

A more tooling-friendly is probably nix-reviewing a change that sets preUnpack to «true».

>The build failures all sound like out-of-tree modules that I wouldn't expect to be compatible with 5.8 yet though. (The popular ones (ZFS and Nvidia) both work however).

Ah, makes sense

>Perhaps we should declare which ABIs each module are compatible with so that nobody even attempts to build them for incompatible kernels.

Well, you often do not know in advance if the next release will contain breaking API changes for free but out-of-tree modules.
