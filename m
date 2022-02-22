From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Tue, 22 Feb 2022 05:55:29 +0000
Message-ID: <161003.c1047451180@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1047451180
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another wrinkle is some apps ship only SVG icons (e.g., GNOME apps). Probably not a bad idea to generate icons of the appropriate size using `rsvg-convert`. I need to play around with some ideas to see what doesn’t make things too ugly, magical, or complicated. The icon should ideally look the same as it does on GNOME/KDE/etc.

I also think it’s a good idea to support apps that provide their own `.icns` or even `Asset.car` file. For example, the kitty icon (see below) is basically broken when forced into a squircle by macOS. However, kitty has an iconset, which uses a white background with a bit of a gradient.

https://user-images.githubusercontent.com/7413633/155071288-e34dbe6a-1982-4933-9652-02f6397ee2a4.png
