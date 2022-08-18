From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Thu, 18 Aug 2022 15:03:30 +0000
Message-ID: <180976.c1219605262@nixpkgs.nixlore.dev>
In-Reply-To: <180976@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#issuecomment-1219605262
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @schmittlauch , for your feedback and thorough testing!

I just rebased and updated the branch.  Unfortunatelly, the branch now conflicts with other changes in `staging`, namely with https://github.com/NixOS/nixpkgs/commit/fd031c029969f8efdc1b39d37cbafa252f9d9d0b .

The core commit "pulseaudioFull: fix wrapGApp wrapping" is still retained, although some shell commands have been shortened (e.g. "mkdir -p" instead of "mkdir --parents") due to feeback in another pull request ( https://github.com/NixOS/nixpkgs/pull/182360#pullrequestreview-1064424009 ).

While testing, I realized that all pulseaudio nixos vm tests currently fail, for various reasons.  I fixed and extended the tests with more commits:

* The URL to the sample file was broken.
* One part of the test tries to decect the audio mixer via OCR, but this failed.
* The test user wasn't member of the `pulse-audio` access group, which is needed to access the system-wide daemon.
* I added tests for `pulseaudioFull` and for `pacmd`.  This should detect further problems with `pacmd`.

I tested this branch, based on current `nixos-unstable` ( 762b003329510ea855b4097a37511eb19c7077f0 ):

* All (now four) pulseaudio vm tests pass.
* I also tested audio playback with pulseaudio and pulseaudioFull on my machine (only the user daemon, not the system-wide version), and it works fine.

Due to the conflict with current `staging`, I simply rebased again, onto `staging` itself.  Resolving the conflict seemed easy as I just concatenated the different `preFixup` scripts.  However, I no longer can test the brach as it would recompile almost everything locally.  If there is any way I can further test this pull request, please let me know.

Thanks again, @schmittlauch, for you help with fixing this issue and preparing this branch.  I will now turn it into a proper pull request for staging.

Notifying pulseaudio maintainer: @lovek323
Notifying pulseaudio vm test maintainer: @Synthetica9
Notifying author of conflicting commit: @wegank , maybe you can verify that this branch doesn't clash with your changes.
