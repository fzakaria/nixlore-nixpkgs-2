From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: fix xcb plugin issue
Date: Wed, 05 Apr 2023 02:27:07 +0000
Message-ID: <220767.c1496833320@nixpkgs.nixlore.dev>
In-Reply-To: <220767@nixpkgs.nixlore.dev>
References: <220767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220767#issuecomment-1496833320
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooh, yup, I think I was mistaken.

I can reproduce the error on X11 too if I first:
```
unset QT_QPA_PLATFORM
unset QT_QPA_PLATFORM_PLUGIN_PATH
unset QT_PLUGIN_PATH
```

I've got `qt.enable = true;` in my configuration, which I think is why I didn't run into it on my X11 machine:

https://github.com/NixOS/nixpkgs/blob/53dad94e874c9586e71decf82d972dfb640ef044/nixos/modules/config/qt.nix#L113

(I also had other sessions variables set, like `QT_QPA_PLATFORM_PLUGIN_PATH`, from fixing qt issues in the past, so maybe that helped too).

That explains why I didn't run into this on X11. Fixing this in syncplay rather than needing everyone to set `qt.enable = true` seems right to me regardless.
