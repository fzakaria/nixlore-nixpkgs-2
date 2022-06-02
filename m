From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtiff: 4.3.0 -> 4.4.0
Date: Thu, 02 Jun 2022 20:23:47 +0000
Message-ID: <175986.c1145306525@nixpkgs.nixlore.dev>
In-Reply-To: <175986@nixpkgs.nixlore.dev>
References: <175986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175986#issuecomment-1145306525
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks freeimage-unstable-2021-11-01 build with:
```
Source/Metadata/XTIFF.cpp: In function 'BOOL tiff_write_exif_tags(TIFF*, TagLib::MDMODEL, FIBITMAP*)':
Source/Metadata/XTIFF.cpp:752:38: error: '_TIFFDataSize' was not declared in this scope; did you mean 'TIFFDataType'?
  752 |                         if((unsigned)_TIFFDataSize(tif_tag_type) != FreeImage_TagDataWidth(tag_type)) {
      |                                      ^~~~~~~~~~~~~
      |                                      TIFFDataType
```

freeimage is using a non-public libtiff API that was removed and replaced with a public API. This had [already been reported on the freeimage forum](https://sourceforge.net/p/freeimage/discussion/36109/thread/2018fdc6e7/) and the [libtiff mailing list](https://www.asmail.be/msg0055228425.html). I'll try applying that patch.
