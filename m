From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: declare proper `app_id` for wrapped executables
Date: Sun, 20 Feb 2022 23:55:44 +0000
Message-ID: <150262.c1046350288@nixpkgs.nixlore.dev>
In-Reply-To: <150262@nixpkgs.nixlore.dev>
References: <150262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150262#issuecomment-1046350288
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I guess I can confirm your observations (passphrase forms don't float, but e.g. the "passphrase isn't safe, select a new one?"-window does - yes I gave the gpg key I generated in a VM for testing purposes a weak passphrase :sweat_smile: ).

And while it's actually quite nice that you seem to have fixed the issue for pinentry-qt (ref https://dev.gnupg.org/D549 for everyone following the thread), I still think there's still an issue with qtwayland on NixOS: I'd like to be able to configure any kind of window in my sway with some sort of matching mechanism, e.g. the `app_id` and this doesn't work for QT applications very well because $0 is called `.foo-wrapped` when using `wrapQTAppsHook`, so I still think that this patch is relevant.

ping @ttuegel any chance to get a review from you? I'm actually using this patch since December on my laptop and it works fine for me :)
