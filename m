From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap file created by the module not compatible with Linux 5.7
Date: Wed, 25 Nov 2020 12:28:42 +0000
Message-ID: <91986.c733677618@nixpkgs.nixlore.dev>
In-Reply-To: <91986@nixpkgs.nixlore.dev>
References: <91986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91986#issuecomment-733677618
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is only a linux 5.7 bug, I have the same issue on 5.4 with /swapfile on f2fs. I think it is dependent on how the file system implements whatever calls fallocate uses, so I think the dd fallback is a better general solution than the ext4 patch.
