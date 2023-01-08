From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Can't find PDF files in "Open"
Date: Sun, 08 Jan 2023 17:11:39 +0000
Message-ID: <209706.c1374883571@nixpkgs.nixlore.dev>
In-Reply-To: <209706@nixpkgs.nixlore.dev>
References: <209706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209706#issuecomment-1374883571
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you say PDF files, are their extensions upper-case `.PDF` by chance (or just not exactly all lower-case `.pdf` in general)? Could you test some other Qt applications that use Qt's file dialogue functions (`qcomicbook` seems to exhibit the same problem)? What DE are you on, is it GTK3-based?

This smells to me like a bug we noticed in a downstream Qt application, where some Qt-GTK interplay in the file dialogues makes capitalisation of file extensions hard to deal with: https://github.com/BambooTracker/BambooTracker/issues/338

I can confirm this on my end with the same workaround we noticed downstream: Forcing Qt to use its own file dialogue instead of the native one fixes it:

`QT_QPA_PLATFORMTHEME= XDG_SESSION_DESKTOP= DESKTOP_SESSION= LD_PRELOAD= XDG_CURRENT_DESKTOP= okular`

![image](https://user-images.githubusercontent.com/23431373/211209501-c0cd9cb4-128b-45f1-99cd-c520813946de.png)
