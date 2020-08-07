From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Fri, 07 Aug 2020 11:48:59 +0000
Message-ID: <91518.c670478298@nixpkgs.nixlore.dev>
In-Reply-To: <91518@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#issuecomment-670478298
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, I think you could argue that it is an "upstream" problem/bug. Based on the appearance of the individual styles in the family, it looks like Delicious-Roman.otf should be the "normal"/regular/default variant, but the style data in the font files is as follows:
> Delicious-Roman: family: "Delicious", style: "Roman"
> Delicious-Heavy: family: "Delicious Heavy"  "Delicious", style: "Regular" "Heavy"
> Delicious-SmallCaps: family: "Delicious SmallCaps"  "Delicious", style: "Regular" "SmallCaps"

It doesn't seem unreasonable that fontconfig favours the heavy and smallcaps styles, as they claim to be "Regular" fonts, which are in the "Delicious" family. Delicious-Roman, on the other hand, claims to be a "Roman" style, which nobody asked for.

I believe there are a few possible workarounds/fixes:
* Don't install the heavy and smallcaps styles: The simplest solution if it's just for you, but probably not suitable if packaging the font for other to use.
* Patch the font to make the style metadata better match the actual fonts and their intended usage: Plausible, but not trivial as we don't compile the fonts ourselves.
* Add a snippet to `/etc/fonts/conf.d`: NixOS already has things like `fonts.fontconfig.localConf` for users to add their own rules. If we are going to have something like `mkFont`, could it maybe allow font packages to specify fontconfig configuration snippets which get concatenated and written to a file with suitable priority in `/etc/fonts/conf.d`? This would mean that for problematic font families like this, you could write a short snippet to tell fontconfig that "Delicious Roman" is the preferred font in the "Delicious" family.

As you can probably tell, I'm leaning towards the last option, though I haven't tried to implement it yet, and I don't know how common fonts with messed-up metadata are yet.
