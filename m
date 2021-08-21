From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Sat, 21 Aug 2021 02:50:31 +0000
Message-ID: <134605.rc693292309@nixpkgs.nixlore.dev>
In-Reply-To: <134605.rc691146574@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev> <134605.rc691146574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605#discussion_r693292309
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/candle-settings.diff b/pkgs/applications/misc/candle/candle-settings.diff
> @@ -0,0 +1,7 @@
> +--- a/frmmain.cpp	1969-12-31 19:00:01.000000000 -0500
> ++++ b/frmmain.cpp	2021-08-16 22:17:17.502429125 -0400
> +@@ -88,1 +88,3 @@
> +-    m_settingsFileName = qApp->applicationDirPath() + "/settings.ini";

My hunch would be that something like

```c++
m_settingsFileName = QStandardPaths::locate(QStandardPaths::ConfigLocation, "settings.ini");
if (m_settingsFileName.isEmpty()) {
  m_settingsFileName = QStandardPaths::writableLocation(QStandardPaths::ConfigLocation) + "/settings.ini";
}
```

would be better... but since being properly cross-platform might not be a priority here so I'm not too fussed. It would be nice if we could have it work properly on Darwin, though, I guess.
