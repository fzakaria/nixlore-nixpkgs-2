From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Sun, 12 Mar 2023 11:45:43 +0000
Message-ID: <215905.c1465172495@nixpkgs.nixlore.dev>
In-Reply-To: <215905@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#issuecomment-1465172495
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, so I managed to make the runtime-patched files writable via an upstream PR, I hope it will be accepted!

Now, it seems that the updater is broken, I guess the binary should be patched-elf to work with NixOS, but don't you think it could be interesting to wrap ```firefoxpwa``` with a script that softlinks the ```${pkgs.firefox}/lib/firefox/*``` folder and disable auto-updates, to increase reproducibility and update via NixOS?

Also, the sound and notifications seem to be broken. Can you reproduce? Do you think ```firefoxpwa``` should be built with ```libpulseaudio``` and ```libnotify``` ?
I found a fix, inspired by the ```firefox``` derivation: https://github.com/camillemndn/nixpkgs/commit/9072e7fe76e27829d72899c12cb54d92e3cdc203 but I guess it could be improved.

Thanks!
