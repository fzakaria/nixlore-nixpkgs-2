From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Sun, 18 Jun 2023 14:44:38 +0000
Message-ID: <225748.c1596172626@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1596172626
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another wandering git bisect user: this change broke software mixing in ALSA (dmix).
It means if you run any application that plays audio inside the FHS environment, it will seize the raw playback device and no other program will be able to use it.
The reason is that by default buildFHSEnv unshares the IPC namespace and breaks the POSIX shared memory [API](https://man7.org/linux/man-pages/man7/shm_overview.7.html), used by ALSA to coordinate processes generating the audio streams.
