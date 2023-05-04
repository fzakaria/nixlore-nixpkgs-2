From: "mberndt123" <mberndt123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Thu, 04 May 2023 22:11:50 +0000
Message-ID: <229767.c1535476050@nixpkgs.nixlore.dev>
In-Reply-To: <229767@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#issuecomment-1535476050
X-GitHub-Login: mberndt123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao ,

I'm afraid I don't understand your comment regarding the generator. All it does is read the `stratis.rootfs.pool_uuid` kernel parameter and generate a service unit with an `Environment=STRATIS_ROOTFS_UUID=…` line from that. The reason they do it that way is that you can use the same initrd to boot from different stratis volumes just by changing the kernel command line. But in NixOS that is impossible anyway because there is no `root=…` parameter on the kernel command line, so being able to configure the pool UUID on the kernel command line is pointless.
