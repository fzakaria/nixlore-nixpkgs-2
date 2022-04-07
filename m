From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Thu, 07 Apr 2022 13:35:23 +0000
Message-ID: <147786.c1091747519@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-1091747519
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That may be the issue. asusd is definitely what's overwriting the file though, I tried setting the profile to Quiet, disabling the asusd service, then rebooting, and `profile.conf` doesn't change until I the asusd service is started again. I think what's happening is the profile isn't surviving the reboot inside the bios/whatever low level system is responsible for that, then when asusd starts it realizes the file is out of sync with what's actually happening so it updates it. I'm going to do some testing with the behaviour on my arch installation to see if the profile survives reboots without asusd running.

Update: on arch the profile persists if asusd is running on boot, which is different from what happens on NixOS. However, if the asusd service is disabled on startup, then when it is re-enabled the profile listed in `profile.conf` reverts to balanced, which seems to match the behaviour on NixOS.
