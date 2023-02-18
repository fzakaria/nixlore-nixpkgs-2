From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable extra fonts in kernel configuration
Date: Sat, 18 Feb 2023 22:27:10 +0000
Message-ID: <210070.c1435782294@nixpkgs.nixlore.dev>
In-Reply-To: <210070@nixpkgs.nixlore.dev>
References: <210070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210070#issuecomment-1435782294
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here with a NVIDIA card and a 3840x1600 monitor. tty0 console text covers the entire screen. I couldn't resolve this issue manually with `boot.initrd.availableKernelModules = [ "nvidia" ];` and `boot.kernelParams = [ "video=DP-3:3840x1600@60" ];` (DP-3 is my monitor).

Setting the font manually to the default value (`console.font = "Lat2-Terminus16";`) gives the right font size but this particular font doesn't have antialiasing which looks quite bad on a HIDPI monitor.
