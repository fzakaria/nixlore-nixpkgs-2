From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:04:48 +0000
Message-ID: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to update the mailreader Himalaya which uses a *.desktop
file in their Git repository `cp`’d over in the build step. This
*should* be supported however, the new code from the GitHub merge
request #161374, the desktop file fails on `Terminal=true` saying the
value must be a boolean or none. This makes sense, but the way this
configuration file is parsed, `true` is not considered a boolean. This
is interesting because the `boolOrNullToString` checks for boolean type
then immediately casts to string. My quick & dirty solution is to check
if the string is specifically `true` or `false` and if so, allow it.

Additionally `nixpkgs-fmt` was ran, because these are the `nixpkgs`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162460
base-commit: 3b600b16d07a08e97c37de283b7448fb15ea2005
