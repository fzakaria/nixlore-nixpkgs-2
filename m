From: "JoseExposito" <JoseExposito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.x11-gestures: can't find Touchegg
Date: Sat, 04 Dec 2021 16:40:38 +0000
Message-ID: <148457.r823282870@nixpkgs.nixlore.dev>
In-Reply-To: <148457@nixpkgs.nixlore.dev>
References: <148457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148457#pullrequestreview-823282870
X-GitHub-Login: JoseExposito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Touchégg and this extension developer here.

I arrived a bit late to review this. While this solution works fine, the steps to find the system configuration file are:

> If $XDG_CONFIG_DIRS is set, check if the config is present in one of those directories. Otherwise, fallback to /etc/xdg, as in the spec:
> https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html
> Finally, fallback to `/usr/share/touchegg/touchegg.cong` for backwards compatibility.

https://github.com/JoseExposito/gnome-shell-extension-x11gestures/blob/master/src/touchegg/ToucheggConfig.js#L165

So, there is no need to patch the code, adding the right path to `$XDG_CONFIG_DIRS` should be enough.
