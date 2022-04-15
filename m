From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto-fonts: switch to variable fonts
Date: Fri, 15 Apr 2022 18:15:00 +0000
Message-ID: <166953.c1100272951@nixpkgs.nixlore.dev>
In-Reply-To: <166953@nixpkgs.nixlore.dev>
References: <166953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166953#issuecomment-1100272951
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, disk usage report on a download of https://github.com/googlefonts/noto-fonts:
```
755M    ./archive
483M    ./hinted/ttf
669M    ./unhinted
267M    ./unhinted/otf
336M    ./unhinted/ttf
47M     ./unhinted/variable-ttf
21M     ./unhinted/slim-variable-ttf
```
So sparse git checkout is the way to go, to avoid the archive directory.

Now, comparing the options:

| Option  | noto-fonts size | noto-extra size | Sum |
| --- | --- | --- | --- |
| Hinted TTF | 71M | 393M | 464M |
| Unhinted TTF | 52M | 269M | 321M |
| Pure OTF | 38M | 210M | 248M |
| OTF+Slim VF, OTFs in noto-extra | 41M | 194M | 235M |
| OTF+Slim VF, VF in noto-extra | 41M | 65M | 106M |
| OTF + VF in noto-extra | 38M | 67M | 105M |
| OTF + VF in noto | 59M | 26M | 84M |

edit: numbers redone with a Python script based on actual font family names. Discovered several bugs in the font files during this.

The VF options are all combined with (unhinted) OTF since the variable fonts cover only a subset of the fonts.

The slim VF doesn't have Light, so to keep the same font set noto-font  would include Light and LightItalic OTFs (5M or so).  As I thought, Slim seems like a loser. It's worse than shipping the individual OTF's, by 3M (because it includes Medium and SemiBold). And it duplicates the font weights with VFs in noto-extra, which save a lot of space.

The full variable fonts can either be in noto-fonts or noto-extra. If they are in noto-extra, we have to ship the normal OTF fonts `NotoX-Regular`; if in noto-fonts we can skip this. VF in noto-extra minimizes the size of noto-fonts, while VF in noto-fonts minimizes Hydra usage and avoids shipping fonts twice. Even with the VF in noto-fonts, it's still a savings versus the hinted TTF. 

So overall this confirms my initial thoughts, ship the full VF set in noto-fonts. What do other people think?
