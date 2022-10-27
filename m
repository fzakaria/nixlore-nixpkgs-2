From: "sudnam" <sudnam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of custom home option in transmission result failed to set up mount namespacing error
Date: Thu, 27 Oct 2022 19:39:31 +0000
Message-ID: <183429.c1293981664@nixpkgs.nixlore.dev>
In-Reply-To: <183429@nixpkgs.nixlore.dev>
References: <183429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183429#issuecomment-1293981664
X-GitHub-Login: sudnam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pio2398 I had the same problem and managed to fix it by creating the settings directory, i.e. `mkdir -p /mnt/storage-a/media/transmission/.config/transmission-daemon for your use case`. Guess the pre-start script isn't run or has some problem which makes it not create the directory.
