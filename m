From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox gets wrong timezone on NixOS
Date: Fri, 16 Jun 2023 02:08:47 +0000
Message-ID: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### firefox doesn't have correct timezone on NixOS



### Steps To Reproduce
Steps to reproduce the behavior:
1. NixOS has correctly set timezone with  `time.timeZone = "Asia/Shanghai"`

2. run `date` and `timedatectl` all return correct timezone
3. open Chromium and test timezone with https://webbrowsertools.com/timezone/ timezone is correct
4. open Firefox and test timezone with https://webbrowsertools.com/timezone/ timezone is wrong, in my case it shows `GMT-0500 (Central Daylight Time)`
(doesn't matter if it's firefox or firefox-beta, `privacy.resistFingerprinting` is false)
5. run firefox with TZ set works, eg `TZ=Asia/Shanghai /nix/store/pnm2qqfwpg7gqvybp2p0cghci3nm94my-firefox-114.0b7/bin/firefox`, visit https://webbrowsertools.com/timezone/ and timezone is correct now
6. my observation is Firefox needs TZ explicit set, which NixOS doesn't

### Additional context
Possibly  related to https://github.com/NixOS/nixpkgs/issues/23053

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238025
