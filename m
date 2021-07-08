From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elfkickers: 3.1a -> 3.2
Date: Thu, 08 Jul 2021 21:53:42 +0000
Message-ID: <124178.c876770481@nixpkgs.nixlore.dev>
In-Reply-To: <124178@nixpkgs.nixlore.dev>
References: <124178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124178#issuecomment-876770481
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Utilities seem to work in my basic testing :), but to address the build warnings (whoa those are neat!):

>     * `gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Checked: file headers mention "GPLv2+" so I think it's safe to go to gpl2Plus :).

>     * `makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

I think this can be fix by replacing with ``makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" "prefix:=${placeholder "out"}" ];``.

---

Let's see if I can restore enough setup to add commits for these... :innocent:  (gimme a few minutes :))

Also:

@GrahamcOfBorg build pkgsMusl.elfkickers

(works locally FWIW)

Also, mostly self-note:

Cross is broken because of hardcoded reference to 'ar' in a few makefiles (easy to fix), as well as attempting to build+run a utility that's not worth working around (IMO) presently, but just wanted to note it :).
