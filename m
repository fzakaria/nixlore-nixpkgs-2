From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop autostart does not work on NixOS
Date: Thu, 09 Dec 2021 07:14:31 +0000
Message-ID: <148551.c989578347@nixpkgs.nixlore.dev>
In-Reply-To: <148551@nixpkgs.nixlore.dev>
References: <148551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148551#issuecomment-989578347
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch can fix this issues:
````diff
diff --git a/Telegram/SourceFiles/platform/linux/specific_linux.cpp b/Telegram/SourceFiles/platform/linux/specific_linux.cpp
index 66acd0b2f..46c264365 100644
--- a/Telegram/SourceFiles/platform/linux/specific_linux.cpp
+++ b/Telegram/SourceFiles/platform/linux/specific_linux.cpp
@@ -321,7 +321,7 @@ bool GenerateDesktopFile(
 				qsl("^Exec=telegram-desktop(.*)$"),
 				QRegularExpression::MultilineOption),
 			qsl("Exec=%1 -workdir %2\\1").arg(
-				EscapeShellInLauncher(cExeDir() + cExeName()),
+				EscapeShellInLauncher(cExeDir() + "telegram-desktop"),
 				EscapeShellInLauncher(cWorkingDir())));
 
 		fileText = fileText.replace(
````
