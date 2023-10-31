From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons in Telegram Desktop pixelated when using display scaling in KDE
Date: Tue, 31 Oct 2023 04:25:10 +0000
Message-ID: <239814.c1786425971@nixpkgs.nixlore.dev>
In-Reply-To: <239814@nixpkgs.nixlore.dev>
References: <239814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239814#issuecomment-1786425971
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt supports it. But Telegram is a legacy application in terms of HiDPI: it was developed in 2013, long before Qt got HiDPI support and is not compatible with Qt's HiDPI. At that point Telegram has thousands of lines of code implementing widgets and all these lines have to be rewritten to support fractional scaling and runtime scaling changes. It's clear this is not going to happen so if you need native fractional scaling support then you better trash tdesktop out and use something other e.g. [Telegram Electron](https://github.com/Ajaxy/telegram-tt/releases/latest). tdesktop is likely to forever be blurry on other than integer scaling factors, support only one screen scaling (unless Qt gets in the way and rescales with ruining picture quality) and not to have support for runtime scale factor changes (again unless Qt gets in the way).
