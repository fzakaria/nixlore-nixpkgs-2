From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sun, 01 Mar 2026 04:16:01 +0000
Message-ID: <188086.c3979060160@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-3979060160
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked [in another thread](https://github.com/ungoogled-software/ungoogled-chromium/issues/2932#issuecomment-3973810458), and it appears that there is still no way to globally install unpacked extensions on NixOS.

This seems like a very easy problem to solve, and I think that it is clearly worth solving in order to reach feature parity with every other Linux distro. It sounds like we could merge this patch as is, or if that is too much complexity/maintenance burden it would suffice to maintain a one-line patch that just changes `kFilepathSinglePrefExtensions` from `/usr/share/chromium/extensions` to  `/etc/chromium/extensions` or similar (along the lines of [other patches](https://github.com/NixOS/nixpkgs/blob/c7411f7d53204c98e5561eafe49d35845a92342c/pkgs/applications/networking/browsers/chromium/patches/chromium-initial-prefs.patch) we currently maintain).

@networkException do you have any thoughts on which approach you would prefer?
