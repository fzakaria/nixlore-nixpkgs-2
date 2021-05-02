From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: add option for extra python packages
Date: Sun, 02 May 2021 07:58:05 +0000
Message-ID: <100565.c830767785@nixpkgs.nixlore.dev>
In-Reply-To: <100565@nixpkgs.nixlore.dev>
References: <100565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100565#issuecomment-830767785
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we could add the dependency to the extension because the extension uses the built-in python in inkscape.

https://inkscape.org/develop/extensions/ suggests inkscape extensions may be in python, but don't need to be - so perhaps it is possible to use a different python for inkscape than for the extension.

I started trying this out a bit in https://gist.github.com/raboof/bb744b45eb01443cd155956124a6e83d . I'm currently stuck getting it to find GTK3, though. If we can make this work, another advantage of this (aside better isolation) would be that you can add extensions to Inkscape without having to rebuild Inkscape itself.

(I think we should be careful not to delay incremental improvements, like the one proposed in this PR, by searching for 'even better' solutions like "add the dependency to the extension". So if we can't make "add the dependency to the extension" work soon-ish we should consider the approach proposed in this PR again)
