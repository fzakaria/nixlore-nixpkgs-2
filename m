From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard records chromaprint's store path in its INI file but doesn't update that path when chromaprint changes
Date: Tue, 25 Aug 2020 08:19:44 +0000
Message-ID: <96199.c679879523@nixpkgs.nixlore.dev>
In-Reply-To: <96199@nixpkgs.nixlore.dev>
References: <96199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96199#issuecomment-679879523
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picard records the path of the `fpcalc` executable in its `~/.config/MusicBrainz/Picard.ini` file:

~~~
$ grep fpcalc ~/.config/MusicBrainz/Picard.ini
acoustid_fpcalc=/nix/store/cqkrim4iy4y8kb2xmvzpp9m1cg0vvf4j-chromaprint-1.5.0/bin/fpcalc
~~~

Now, when Chromaprint is updated or re-built, you'll get a new version of Picard, because depends on Chromaprint. That new version has the new and proper path to Chromaprint, but since your `Picard.ini` file still contains the *old path*, you'll be using the wrong store path for `fpcalc`. That works fine for a while, but eventually the Nix garbage collector runs and deletes the old version of Chromaprint, and then Picard will no longer be able to execute it. This is what happened on your machine.

What can you do to fix that?

1. In Picard, choose the "Options" item in the "Options" menu. Select the "Fingerprinting" tab. Select the "Restore Defaults" button to update the "Fingerprint calculator" to the new path. It's kinda ironic that Picard *knows* the proper path but won't use it until you tell it to.

2. Alternatively, install `chromaprint` into your `$PATH` and change the configured path in `~/.config/MusicBrainz/Picard.ini` to `fpcalc`, i.e. use no explicit path for the binary so that Picard will find it through $PATH resolution.

Unfortunately, we cannot easily fix that issue in Nix. I suppose we could patch Picard to record the choice `fpcalc` by default and then add Chromaprint's store derivation to `$PATH` in the generated wrapper script.
