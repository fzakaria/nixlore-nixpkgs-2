From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.1.0 -> 4.2.0
Date: Wed, 24 Feb 2021 14:27:39 +0000
Message-ID: <114196.c785113275@nixpkgs.nixlore.dev>
In-Reply-To: <114196@nixpkgs.nixlore.dev>
References: <114196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114196#issuecomment-785113275
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we enable libdeflate support?

> Added support for optional building against libdeflate for faster Zip/Deflate compression/decompression.
>
> We now have 2 kinds of builds with the Zip/Deflate codec:
> 
>     zlib only
>     zlib + libdeflate
> 
> Speed improvements in the 35%-50% range can be expected when libdeflate is used. Compression level up to 12 is now supported (capped to 9 when zlib is used). Still requires zlib for situations where libdeflate cannot be used (that is for scanline access, since libdeflate has no streaming mode)
> 
> Pseudo-tag TIFFTAG_DEFLATE_SUBCODEC=DEFLATE_SUBCODEC_ZLIB/DEFLATE_SUBCODEC_LIBDEFLATE is added to control which subcodec (zlib or libdeflate) should be used (it defaults of course to libdeflate, when it is available). This is mostly aimed at being used on the writing side, to be able to reproduce output of previous libtiff versions at a binary level, in situations where this would be really needed. Or as a safety belt in case there would be unforeseen issues with using libdeflate. It can be used to know when libdeflate is available at runtime (DEFLATE_SUBCODEC_LIBDEFLATE will be the default value in that situation).
> 
> Of course, deflate codestreams produced by libdeflate can be read by zlib, and vice-versa.
