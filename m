From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Thu, 07 Dec 2023 21:05:48 +0000
Message-ID: <123784.c1846111902@nixpkgs.nixlore.dev>
In-Reply-To: <123784@nixpkgs.nixlore.dev>
References: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784#issuecomment-1846111902
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is due to pipewire being able to use shorter quantums (i.e. lower latency) than pulseaudio. That would likely make firefox wake up more frequently to send more data to the audio API. With pipewire you can use `pw-top` to monitor this. If you want lower CPU use in exchange for slightly worse latency you should be able to configure the minimum quantum to something larger.
