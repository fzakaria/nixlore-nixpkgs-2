From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: set explicit --enable-libass
Date: Wed, 22 Jul 2020 07:46:01 +0000
Message-ID: <92839.c662299505@nixpkgs.nixlore.dev>
In-Reply-To: <92839@nixpkgs.nixlore.dev>
References: <92839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92839#issuecomment-662299505
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't make ffmpeg compile with this feature, unless the `--enable-libass` flag is explicitly given?

Yes exactly. `libass` is only included in the closure of the ffmpeg built by this patch (second store path, first one is built on f70a54893e5).

    $ grep -r libass /nix/store/31f7rphfsgr936clj6cx9msym539x69f-ffmpeg-4.3-bin /nix/store/g1i51f0pdqvbsaahhlvi2y39mlfx8l8b-ffmpeg-4.3-bin
    Binary file /nix/store/g1i51f0pdqvbsaahhlvi2y39mlfx8l8b-ffmpeg-4.3-bin/bin/ffmpeg matches
    Binary file /nix/store/g1i51f0pdqvbsaahhlvi2y39mlfx8l8b-ffmpeg-4.3-bin/bin/ffprobe matches

The size has a little increased
 
    $ nix path-info -Sh /nix/store/31f7rphfsgr936clj6cx9msym539x69f-ffmpeg-4.3-bin /nix/store/g1i51f0pdqvbsaahhlvi2y39mlfx8l8b-ffmpeg-4.3-bin

    /nix/store/31f7rphfsgr936clj6cx9msym539x69f-ffmpeg-4.3-bin       149.5M
    /nix/store/g1i51f0pdqvbsaahhlvi2y39mlfx8l8b-ffmpeg-4.3-bin       152.1M
