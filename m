From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix: build wkhtmltopdf with patched Qt4
Date: Mon, 31 Aug 2020 22:29:58 +0000
Message-ID: <96379.c684076427@nixpkgs.nixlore.dev>
In-Reply-To: <96379@nixpkgs.nixlore.dev>
References: <96379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96379#issuecomment-684076427
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm OK with keeping it working with Qt4 if possible.

wkQt on master probably does not include webkit due to #92261 and [missing dependencies](https://github.com/NixOS/nixpkgs/blob/704e9e9b24f4de2db08ff6499ae4c3b4c08fcd98/pkgs/development/libraries/qt-4.x/4.8/default.nix#L195-L196). You can either add them to the overridden buildInputs or replace `wkQt = qt4.overrideAttrs` with `wkQt = (qt4.override { buildWebkit = true; }).overrideAttrs`, but you will have to [fix the build](https://github.com/NixOS/nixpkgs/pull/92261#issuecomment-654125502) of the old gstreamer first.
