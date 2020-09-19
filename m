From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update protonmail-bridge to 1.3.x
Date: Sat, 19 Sep 2020 17:24:20 +0000
Message-ID: <97991.c695334770@nixpkgs.nixlore.dev>
In-Reply-To: <97991@nixpkgs.nixlore.dev>
References: <97991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97991#issuecomment-695334770
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for your reply. My thoughts are below:

> Should we wait for protonmail-bridge to upgrade qt to a version we have?

I'm afraid that this might take too long: IIRC they are using a version that is too recent and patching and using Qt with NixOS is not trivial. I would definitely need the help of some NixOS Qt expert to get it to build. Others are interested in improving the situation though (https://github.com/ProtonMail/proton-bridge/issues/16).

It may be possible to eventually use our own Qt (https://github.com/therecipe/qt/wiki/Installation-on-Linux#your-system-package-managers-version-without-android-support) but it feels like a lot of work.


> Should we do two packages, one cli-only and one with gui?

If we were able to build with Qt, that wouldn't be a bad idea, but even giving the option to build cli-only version and then let users do so in, say, an overlay wouldn't be bad (the cli-only build is pretty simple and does not take long), see e.g.  the optional Gtk support for the Awesome WM (#61161)

> Should we remove the old version of protonmail-bridge and update it to a cli-only version?

Considering the above, I would say **yes**. My view on this is that it would be better to have a working *recent* version of the bridge, even though limited to CLI only, rather than an outdated one.

Another advantage to building it from source is that we can disable the Sentry reports and increase privacy

https://github.com/ProtonMail/proton-bridge/blob/bfdfc81d65dacde57538def61af70195ca397b02/pkg/constants/constants.go#L33
