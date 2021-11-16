From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Tue, 16 Nov 2021 00:18:16 +0000
Message-ID: <145778.rc749778551@nixpkgs.nixlore.dev>
In-Reply-To: <145778.rc748750621@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.rc748750621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r749778551
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +    name = "ffmpeg-4.4.gz";
> +    sha256 = "45M5oArfpTuGONyeem9+a2bXCrfw7TEILoZ4znXrcPo=";
> +  };
> +in
>  stdenv.mkDerivation rec {
>    pname = "processing";
> -  version = "3.5.4";
> +  version = "1276-4.0b1";

For what it's worth, I think it makes sense to change it to `4.0b1`.

If you look at the Processing 3 repo, releases are named:
- `3.5.4`
- `3.5.3`
- `3.5.2`
- etc.

but the release information and git tag also contain the revision, e.g. `3.5.4`:
- git tag: `processing-0270-3.5.4`
- release header: `PROCESSING 3.5.4 (REV 0270) - 17 January 2020`
- [link to release](https://github.com/processing/processing/releases/tag/processing-0270-3.5.4)

This is also consistent with the Processing.org download links, the version being `processing-4.0b1.zip`.

I.e. the revision is not part of the "version" of Processing when I download it.
