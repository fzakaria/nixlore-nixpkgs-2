From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6Packages.qtools - binaries are in .dev output
Date: Thu, 24 Nov 2022 02:36:54 +0000
Message-ID: <202622.c1325872736@nixpkgs.nixlore.dev>
In-Reply-To: <202622@nixpkgs.nixlore.dev>
References: <202622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202622#issuecomment-1325872736
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current behavior is due to us unconditionally moving `$out/bin` to `$dev/bin`, while in qt-5 only the devtools are cherry picked:
https://github.com/NixOS/nixpkgs/blob/878cb61054ad018729171107120e282ab7051adc/pkgs/development/libraries/qt-6/qtModule.nix#L36
