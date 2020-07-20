From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontpreview: init at 1.0.6
Date: Mon, 20 Jul 2020 14:58:02 +0000
Message-ID: <93535.c661092566@nixpkgs.nixlore.dev>
In-Reply-To: <93535@nixpkgs.nixlore.dev>
References: <93535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93535#issuecomment-661092566
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--preview-text` don't work

help says:

>--preview-text        preview text that should be displayed in the font preview window

so does it only work in window mode and not in file creation mode? idk

works

`fontpreview -o input.png -i ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf`

same result

`fontpreview -o input.png -i ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf --preview-text "The quick brown fox jumps over the lazy dog."`

still default text

`fontpreview --preview-text "The quick brown fox jumps over the lazy dog."`


even an error

```
[nix-shell:~/.cache/nixpkgs-review/pr-93535]$ fontpreview -i ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf --preview-text "The quick brown fox jumps over the lazy dog."
convert: unable to open image `/home/davidak/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf.png': Read-only file system @ error/blob.c/OpenBlob/2881.
convert: WriteBlob Failed `/home/davidak/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf.png' @ error/png.c/MagickPNGErrorHandler/1642
```

might be all upstream issues

**Update**: yes, known issue https://github.com/sdushantha/fontpreview/issues/41
