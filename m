From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Wed, 20 Jul 2022 00:06:53 +0000
Message-ID: <181788.c1189664427@nixpkgs.nixlore.dev>
In-Reply-To: <181788@nixpkgs.nixlore.dev>
References: <181788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181788#issuecomment-1189664427
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you able to launch it on DRM using `3.11.28-beta4`, the version in the Jovian Experiments repo?

Unfortunately not, I've tried a number of different vesions but none launch successfully from a VT console, at least not with my Nvidia card, haven't really tested with the Intel chip.

**update**
decided to give it a go with the intel chip and that also failed on some vulkan assertion, so either my intel chip doesn't support some required vulkan feature or there is bug there as well. Retroarch works from a VT with either chip so I'm leaning toward the second :shrug: 

**update 2**
A little bit more digging revealed it is failing on xwayland init (only from a VT) :disappointed: 
https://github.com/Plagman/gamescope/issues/526#issuecomment-1189685887
