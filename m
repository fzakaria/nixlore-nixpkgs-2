From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: timesyncd doesn't seem to sync if the clock is too far off (DNSSEC?) - thus breaking all DNS
Date: Mon, 23 May 2022 19:41:56 +0000
Message-ID: <174173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174173
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm bringing up new RPis and their clocks are often wrong.

Even though upstream systemd has given `timesyncd` exceptions to be able to skip dnssec check for ntp sync, it doesn't... appear to be working.

If I set the date manually, often by time I check timesyncd will have already taken care of kicking in and it reports that it's synced.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Skew the clock badly.
2. Enable `timesyncd`.
3. Reboot and see if your DNS works

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174173
