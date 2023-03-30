From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Thu, 30 Mar 2023 19:14:38 +0000
Message-ID: <223939.c1490802043@nixpkgs.nixlore.dev>
In-Reply-To: <223939@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#issuecomment-1490802043
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated nvidia-modprobe to create symbolic links in /dev/char when creating the /dev/nvidia* device nodes. This resolves an issue that prevented the device nodes from working with newer versions of runc

This probably requires changes to the udev rules in the `hardware/video/nvidia` module, pinging @nrdxp as the last person who touched those.

> Added compatibility for Linux kernels with Indirect Branch Tracking (IBT).

This also breaks the heuristic we use to disable ibt (drivers >= 530), might need to add a passthru override property.
