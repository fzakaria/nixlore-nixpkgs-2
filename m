From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio: `bwrap: Can't find source path /System: No such file or directory`
Date: Fri, 05 Feb 2021 22:16:41 +0000
Message-ID: <112045.c774317959@nixpkgs.nixlore.dev>
In-Reply-To: <112045@nixpkgs.nixlore.dev>
References: <112045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112045#issuecomment-774317959
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, found out the reason for this one. Windows had opened this filesystem using btrfs for windows, and created /"$RECYCLE.BIN" and /"System Volume Information" directories. So unsure whether it's the way it's wrapped or if it would've happened on any OS.
