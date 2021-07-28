From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix suspend script paths since 470.57.02
Date: Wed, 28 Jul 2021 21:26:29 +0000
Message-ID: <131838.c888632830@nixpkgs.nixlore.dev>
In-Reply-To: <131838@nixpkgs.nixlore.dev>
References: <131838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131838#issuecomment-888632830
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer adding
```
if [ -e systemd/nvidia-sleep.sh ]; then
  mv systemd/nvidia-sleep.sh ./
fi
if [ -e systemd/system-sleep/nvidia ]; then
  mv systemd/system-sleep/nvidia ./
fi
```
to move the files to the location, where the rest of the script expects them.
The builder is used for a range of different versions (beta, legacy_340, legacy_390, stable, vulkan_beta) and older ones using the old path would break otherwise.
