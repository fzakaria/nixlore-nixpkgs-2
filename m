From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possibly misleading/wrong explanation of fonts.fontDir.enable option
Date: Mon, 04 Oct 2021 16:23:46 +0000
Message-ID: <140496.c933646816@nixpkgs.nixlore.dev>
In-Reply-To: <140496@nixpkgs.nixlore.dev>
References: <140496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140496#issuecomment-933646816
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that my usage does not involve the X server at all (it's a web application that requires some of those fonts to build a PDF report), as a workaround I re-added that pathsToLink setting in the app configuration.

I did remove the `pathsToLink` line because the fonts directory has been moved to `/share/X11/fonts` and if `xserver.enable` is true, that directory is already being symlinked.

The problem is that I (wrongly) assumed fontdir would only be used with X.org/wayland. The solution is exactly what you did: just add back `environment.pathsToLink = [ "/share/X11/fonts" ]`.

I'll open a pull request later to fix it. Thank you for reporting this.
