From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Fri, 27 Oct 2023 22:49:30 +0000
Message-ID: <255185.c1783588714@nixpkgs.nixlore.dev>
In-Reply-To: <255185@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#issuecomment-1783588714
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually went through all executables and this is what I got.

GUIs:
- JFlash
- JFlashLite
- JFlashSPI
- JLinkConfig
- JLinkGDBServer
- JLinkLicenseManager
- JLinkRTTViewer
- JLinkRegistration
- JLinkRemoteServer
- JLinkSWOViewer
- JLinkUSBWebServer
- JMem
- JScope

CLI-only:
- JLink
- JLinkGUIServer
- JLinkRTTClient
- JLinkRTTLogger
- JLinkSTM32
- JLinkXVCDServer
- JRun
- JTAGLoad


As a sidenote - the official deb package also makes various symlinks without the Exe suffix. 
There are a few exceptions, most notably:
-  `JLinkExe` 
- `JLinkConfigExe`
-  `JLinkGDBServerCLExe`
- `JLinkGUIServerExe` 
- `JLinkRTTViewerExe`
- `JLinkSWOViewerCLExe`
- `JLinkUSBWebServerExe`
- `JLinkXVCDServerExe`

These do not have symlinks without the Exe suffix.
Maybe it would be a good idea to provide symlinks for these too?
