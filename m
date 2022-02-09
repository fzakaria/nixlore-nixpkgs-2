From: "broccoli-is-healthy" <broccoli-is-healthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i18n.extraLocaleSettings does not behave as expected
Date: Wed, 09 Feb 2022 16:26:43 +0000
Message-ID: <157411.c1033947871@nixpkgs.nixlore.dev>
In-Reply-To: <157411@nixpkgs.nixlore.dev>
References: <157411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157411#issuecomment-1033947871
X-GitHub-Login: broccoli-is-healthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I finally had sometime to test few things, and I think that I know what the problem is, at least for me: it's conflict between systemd and GNOME (which is also mentioned on [ArchWiki](https://wiki.archlinux.org/title/Locale#My_system_is_still_using_wrong_language)).

The variables that are set to "wrong" values (for me) are: `LC_NUMERIC`, `LC_TIME`, `LC_MONETARY`, `LC_PAPER` and `LC_MEASUREMENT` which are all set to `en_GB.UTF-8`, which aligns with the GNOME format settings.

I feel like there should be at least a note about this in the `i18n.extraLocaleSettings` description to avoid confusion.
