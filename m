From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram on Wayland doesnt use system cursor theme.
Date: Tue, 07 Nov 2023 01:04:10 +0000
Message-ID: <181176.c1797108019@nixpkgs.nixlore.dev>
In-Reply-To: <181176@nixpkgs.nixlore.dev>
References: <181176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181176#issuecomment-1797108019
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now I've confirmed that libXcursor isn't used at all. libqgtk3 (ie `QT_QPA_PLATFORMTHEME=gtk3`) links against it. Disabling the platform theme makes libXcursor disappear entirely from the LD_DEBUG output.

Let's just drop the LD_LIBRARY_PATH hack because it breaks things.
