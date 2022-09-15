From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Thu, 15 Sep 2022 22:55:44 +0000
Message-ID: <165188.c1248722311@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1248722311
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aou Does using `hardware.nvidia.prime.sync.enable = true;` work? I just want to be sure that it's specifically reverse prime that isn't. I suspect you're using a setup that doesn't run `services.xserver.displayManager.setupCommands` since you needing to those commands yourself.

Also, you might not want reverse prime sync.  Sounds like you want the functionality that already is there with `hardware.nvidia.prime.sync.enable`.  Reverse prime sync is best seen as a (potentially) power saving feature or if you want to primarily render primarily using the iGPU.  Otherwise, if you don't need to use one nvidia GPU's outputs, you really should just use `hardware.nvidia.prime.offload.enable` instead.

I saw you set `allowExternalGpu = true;` Is this an eGPU?  Be careful because I would expect crashes if you unplug an eGPU.
