From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove dependency to utillinuxMinimal
Date: Sun, 06 Sep 2020 20:24:13 +0000
Message-ID: <97294.c687892014@nixpkgs.nixlore.dev>
In-Reply-To: <97294@nixpkgs.nixlore.dev>
References: <97294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97294#issuecomment-687892014
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was d7046947e5f775070b4b44f60c17c6e878e3af8e with your commit cherry-picked.

I just checked the build logs - it seems I ran into some "No space left on device" situations - maybe due too much parallelism while building all kernels at once :laughing: 

I kicked another build, this time building the remaining kernels not in parallel and was successfully able to build all of
```
nix-build -A linux_4_4 -A linux_4_9 -A linux_4_14 -A linux_4_19 -A linux_5_4 -A linux_5_7 -A linux_5_8 --keep-going
```

So this seems to be indeed fine :tada:
