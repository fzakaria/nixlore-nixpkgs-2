From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Wed, 25 Nov 2020 16:30:25 +0000
Message-ID: <104885.c733813741@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-733813741
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, big update (had some time and gave it another shot): I found [ozone/wayland: do not return supported buffer formats if gbm disabled.](https://chromium.googlesource.com/chromium/src/+/3fd9f2846e7ac74bde9c13e9641ab0ae55ae7636) which seemed a likely candidate (we use `ozone_platform_gbm` to make the build work with `use_system_minigbm`) but that commit is already part of 87.0.4280.66. However, `chrome://gpu/` didn't report all GpuMemoryBuffers as software only so I gave `--disable-gpu-memory-buffer-video-frames` a shot which fixed video playback on my system (YAY!).

So launching Chromium with `--disable-gpu-memory-buffer-video-frames` should "fix" video playback in the meantime (not sure how high the performance penalty is but watching 1080p on my system was fine).
