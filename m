From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg: black screen on boot with sddm (with xorg 1.20.11)
Date: Sun, 18 Apr 2021 21:37:56 +0000
Message-ID: <119822.c822065994@nixpkgs.nixlore.dev>
In-Reply-To: <119822@nixpkgs.nixlore.dev>
References: <119822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119822#issuecomment-822065994
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Supposedly hardware.nvidia.modesetting.enable = true is not supported by Nvidia.

What do you mean? I use modesetting on Fedora with no issues, and I've had modesetting enabled in nix as long as I can remember.

> What is hardware.opengl.setLdLibraryPath = true for?

This is for GPU compute which needs to find the nvidia drivers in LD_LIBRARY_PATH in nix shell (I'm aware there are other options, but it's a documented/supported option so it should not cause issues like this). Disabling this actually does start SDDM, but plasma still fails to start (SDDM is frozen). This seems like a regression then. 

No change with d7f66d47c7d7674ebb64fbfe11f79a406524d4ff (The second rev you posted looks to be a typo, as it's 65 characters with the first 64 being identical to the first rev)
