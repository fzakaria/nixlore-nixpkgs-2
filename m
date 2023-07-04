From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons in Telegram Desktop pixelated when using display scaling in KDE
Date: Tue, 04 Jul 2023 23:52:38 +0000
Message-ID: <239814.c1620838957@nixpkgs.nixlore.dev>
In-Reply-To: <239814@nixpkgs.nixlore.dev>
References: <239814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239814#issuecomment-1620838957
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break scaling in any Qt application started by tdesktop itself (be it okular when clicking on a pdf file or KDE settings when clicking 'Open system settings' button in the tdesktop call settings). That's why I ended up with a [Qt patch](https://github.com/desktop-app/patches/blob/963f5b0c2a57f7e90239e64c9e14ed5f043e637e/qtbase_6.5.1/0026-fix-qt-screen-scale-factors-env.patch) in tdesktop upstream, that's just completely broken by both Qt and KDE.

Actually, you can make KDE use the proper APIs for scaling by setting DPI in font settings instead of global scaling in monitor settings (use 96 * your scale factor). But this will make the scaling worse for KDE applications as scaling in Qt 5 is opt-in and KDE rarely opts-in to it in their applications, apparently due to that hack with environment variables which makes the problem hidden.

TL;DR use Wayland if you want non-buggy scaling on KDE. Every other way will lead to noticeable bugs.
