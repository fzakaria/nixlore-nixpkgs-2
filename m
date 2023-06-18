From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: System asks for password for the encrypted SWAP partition that is not configured to mount
Date: Sun, 18 Jun 2023 15:14:19 +0000
Message-ID: <235984.c1596180875@nixpkgs.nixlore.dev>
In-Reply-To: <235984@nixpkgs.nixlore.dev>
References: <235984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235984#issuecomment-1596180875
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to hack it around and forcible turn it off by setting `systemd.services."systemd-cryptsetup@swap".wantedBy = lib.mkForce [];` but in this case system boot hangs infinitely with a message like “Starting ... /dev/mapper/swap (Ns / unlimited)”.
