From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Sat, 21 Jan 2023 20:34:30 +0000
Message-ID: <206378.c1399327787@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-1399327787
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround you can install the `alsa-oss` package to your environment and add it as a wrapper command in the prismlauncher config:

![wrapper](https://user-images.githubusercontent.com/36526063/213885797-a3426bcd-76e7-41c1-b7b2-8e6500b2ebf0.png)

This will let OpenAL load with its OSS backend, with the alsa-oss package bridging OSS to ALSA. I use this on a Pipewire system with both the ALSA and PulseAudio adapters enabled as described in the blog post below and [here](https://nixos.wiki/wiki/PipeWire), as opposed to a PulseAudio system on top of ALSA, so I haven't tested it with that setup but I don't see why it wouldn't work, although you may get worse mixing on your system with applications that connect to ALSA directly vs PulseAudio on top of ALSA.

Credit to this (Chinese) blogpost: [Minecraft on NixOS/Linux cannot initialize OpenAL](https://frnks.top/2022/10/13/2022-10-14-linux_minecraft%E6%97%A0%E6%B3%95%E5%88%9D%E5%A7%8B%E5%8C%96openal%20/) [[Google Translated](https://frnks-top.translate.goog/2022/10/13/2022-10-14-linux_minecraft%E6%97%A0%E6%B3%95%E5%88%9D%E5%A7%8B%E5%8C%96openal%20/?_x_tr_sl=zh-CN&_x_tr_tl=en&_x_tr_hl=en&_x_tr_pto=wapp)]
