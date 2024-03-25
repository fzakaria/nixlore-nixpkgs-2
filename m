From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Mon, 25 Mar 2024 16:24:27 +0000
Message-ID: <130882.c2018400543@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-2018400543
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this error is due to the fact that `/bin/rm` is not existent in NixOs. I created a true issue there https://github.com/NixOS/nixpkgs/issues/294170 but in the meantime I used a dirty workaround I should have listed, which is to run:
```
$ sudo mkdir /bin
$ sudo ln -s /run/current-system/sw/bin/rm /bin
$ sudo ln -s /run/current-system/sw/bin/mkdir /bin
```
This is quite dirty, but does the job until the above issue is fixed.

But really cool, with `  options snd-hda-intel model=auto, enable_msi=1` do you mean that `alsactl init` is not required anymore? Any idea if it is somehow possible to automatically run this when the hardware needs it?
