From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 09:13:29 +0000
Message-ID: <178345.c1204984471@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204984471
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess was a bit off, but indeed it was udev db leaked from initrd to the udevd after switching root. Now that the referenced issue is fixed and released upstream, we can safely enable `initrd-udevadm-cleanup-db.service`, and the udev rules will be properly reevaluated after switching root.
