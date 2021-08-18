From: "gmfawcett" <gmfawcett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Wed, 18 Aug 2021 14:57:21 +0000
Message-ID: <134605.rc691321087@nixpkgs.nixlore.dev>
In-Reply-To: <134605.rc691146574@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev> <134605.rc691146574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605#discussion_r691321087
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/candle-settings.diff b/pkgs/applications/misc/candle/candle-settings.diff
> @@ -0,0 +1,7 @@
> +--- a/frmmain.cpp	1969-12-31 19:00:01.000000000 -0500
> ++++ b/frmmain.cpp	2021-08-16 22:17:17.502429125 -0400
> +@@ -88,1 +88,3 @@
> +-    m_settingsFileName = qApp->applicationDirPath() + "/settings.ini";

Thanks very much for the feedback.  No worries about your C++, mine is just as sloppy. Note that these are QStrings (Qt), not std::strings -- but I can work in the XDG_CONFIG_HOME variant, I forgot about that one. :)

I suggest that we leave the debug statement. The application is already debug-noisy, and this particular piece of information (where is my config being stored) could be useful to the user, esp. given that this is a downstream patch. But I don't feel strongly about it, I will remove it if that's still your preference.

I will be offline for the next few days but will follow up next week on the actions you suggested. Thanks again for your review. :)
