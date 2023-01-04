From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: warning: Setting locale failed after migration to nixos-22.11 channel
Date: Wed, 04 Jan 2023 15:45:54 +0000
Message-ID: <208080.c1371094817@nixpkgs.nixlore.dev>
In-Reply-To: <208080@nixpkgs.nixlore.dev>
References: <208080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208080#issuecomment-1371094817
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I just ran into this with `en_GB.UTF-8`.

Empirically, it affected the machines where I had set `time.timeZone = "Europe/London";`.  The fix was to set `i18n.defaultLocale = "en_GB.UTF-8";` which causes the default value of `i18n.supportedLocales` to include it, which then presumably causes the locale to be built.
