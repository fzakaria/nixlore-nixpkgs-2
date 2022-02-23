From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 06:36:36 +0000
Message-ID: <161003.c1048486121@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1048486121
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push implements turning freedesktop.org icons into an `.icns` file.  The way it works is the hook will check for icons in the expected sizes for a macOS icon (16x16, 32x32, 128x128, 256x256, and 512x512 for scales of 1x and 2x). If it doesn’t find an icon, it will attempt to render it from an SVG file if present or scale another icon if that icon is within the threshold (currently hardcoded to 2 per the default for the spec). If you need a squircle icon, you can get that by setting X-macOS-Squircle to true in the desktop item configuration.

I also had to add `icnsutil` to get support for retina icons. It can also create ARGB, RGB, and icon masks if it turns out we need to do workarounds for versions of macOS that don’t like PNG icon files. Currently, it just defaults to using PNG for everything. Hopefully, Apple eventually patched those rendering bugs (though my experience with filing feedback tells me that might be wishful thinking).
