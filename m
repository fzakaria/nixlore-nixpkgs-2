From: "wengxt" <wengxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 07 Dec 2020 16:39:01 +0000
Message-ID: <104658.c740033898@nixpkgs.nixlore.dev>
In-Reply-To: <104658@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-740033898
X-GitHub-Login: wengxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> fcitx5-rime seems to be broken somehow. Switching to rime in fcitx5 shows the text "Rime (Not available)" and fcitx5-rime cannot be configured in the configuration tool.
> 
> I wonder what might have caused that.

You'd better use strace to figure out what file it tries to load, AFAIK nix is a little special considering its unique directory structure.

You may be inspired by how fcitx is running within flatpak. The key is this script (flatpak also requires to use multiple different prefix): https://github.com/fcitx/flatpak-fcitx5/blob/master/fcitx5.sh

Also, I think you should update all fcitx 5 package to the latest version. This helps avoid the issues like files are install to fcitx5 libdir instead of installing to its own prefix's libdir. Flatpak would face the exact same issue so the build scripts were fixed all together.
