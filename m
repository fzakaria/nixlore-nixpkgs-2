From: "ahcox" <ahcox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-tools: adb: failed to check server version: protocol fault
Date: Thu, 23 May 2024 20:27:27 +0000
Message-ID: <253093.c2127963944@nixpkgs.nixlore.dev>
In-Reply-To: <253093@nixpkgs.nixlore.dev>
References: <253093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253093#issuecomment-2127963944
X-GitHub-Login: ahcox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @imincik I had the same issue with non-nix adb when I tried to connect to ADB inside a docker image remotely.
> 
> What fixed the issue (IIRC) was running `adb server -a` rather than `adb start-server -a`. Could you stop ADB and then run `ADB_TRACE=all adb server -a` and then `ADB_TRACE=all adb devices`?

For those coming here off a grim session of web searching, on Ubuntu 23.10, trying to connect a Google Pixel 7a to Android Studio, after the following sequence, a dialog on the phone asked if I trusted the computer connecting and the Pixel 7a appeared in the devices drop-down in Android studio.
```bash
~/Android/Sdk/platform-tools/adb kill-server
~/Android/Sdk/platform-tools/adb server -a
 ```

Prior to these steps, `~/Android/Sdk/platform-tools/adb devices` had yielded the response: `adb: failed to check server version: protocol fault (couldn't read status): Connection reset by peer`

After them it yields a list of the one device attached.
