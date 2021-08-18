From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Wed, 18 Aug 2021 14:43:34 +0000
Message-ID: <134605.rc691307747@nixpkgs.nixlore.dev>
In-Reply-To: <134605.rc691146574@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev> <134605.rc691146574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605#discussion_r691307747
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/candle-settings.diff b/pkgs/applications/misc/candle/candle-settings.diff
> @@ -0,0 +1,7 @@
> +--- a/frmmain.cpp	1969-12-31 19:00:01.000000000 -0500
> ++++ b/frmmain.cpp	2021-08-16 22:17:17.502429125 -0400
> +@@ -88,1 +88,3 @@
> +-    m_settingsFileName = qApp->applicationDirPath() + "/settings.ini";

Fair. It makes sense this would work on Windows, depending on how the application was installed and ran. Any chance you can look into what those other distros do here? No worries if that sounds like too much of a hassle... :smile:

I think what you wanted to do was something like this:
```cxx
// follow XDG standards
m_settingsFileName = getenv("XDG_CONFIG_HOME") ? std::string(getenv("XDG_CONFIG_HOME")) : (getenv("HOME") ? (std::string(getenv("HOME")) + "/.config") : std::string("/tmp"));
m_settingsFileName.append("/candle/settings.ini");
```

Pardon my sloppy `c++`.

You should also:
- Drop the `qDebug`, which I assume you had in there for testing.
- Include a comment which explains the situation in full.
- ping @matti-kariluoma as the maintainer to make sure they're good with this change, or have any insight on the problem.

Thanks for contributing this @gmfawcett :tada:
