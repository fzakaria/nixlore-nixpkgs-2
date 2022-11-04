From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victor-mono: Move LICENSE.txt to fonts directory
Date: Fri, 04 Nov 2022 21:30:15 +0000
Message-ID: <199485.rc1014479625@nixpkgs.nixlore.dev>
In-Reply-To: <199485.rc1014440598@nixpkgs.nixlore.dev>
References: <199485@nixpkgs.nixlore.dev> <199485.rc1014440598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199485#discussion_r1014479625
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -21,6 +21,7 @@ fetchzip {
>  
>      mv $out/OTF $out/share/fonts/opentype
>      mv $out/TTF $out/share/fonts/truetype
> +    mv $out/LICENSE.txt $out/share/fonts/$name-LICENSE.txt

Thanks for improving on this @Artturin 👌 

I think removing the `LICENSE.txt` altogether from `$out` is fine if the license declaration in [`pkgs/data/fonts/victor-mono/default.nix:33`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/victor-mono/default.nix#L33) is in accordance with [section 2 of the Victor Mono license](https://github.com/rubjo/victor-mono/blob/master/LICENSE#L56-L61):

> 2) Original or Modified Versions of the Font Software may be bundled,
redistributed and/or sold with any software, provided that each copy
contains the above copyright notice and this license. These can be
included either as stand-alone text files, human-readable headers or
in the appropriate machine-readable metadata fields within text or
binary files as long as those fields can be easily viewed by the user.
