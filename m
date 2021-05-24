From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74.extensions.iconv: fix error signalling
Date: Mon, 24 May 2021 10:13:17 +0000
Message-ID: <124075.c846939264@nixpkgs.nixlore.dev>
In-Reply-To: <124075@nixpkgs.nixlore.dev>
References: <124075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124075#issuecomment-846939264
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I noticed that too. It seems like it enables a workaround for it when it's broken in the iconv implementation - see http://git.php.net/?p=php-src.git;a=commit;h=473ec539a1c3d242c8b171dd6a5a98fa17e05c13. It's broken in the `glibc` implementation, but works if `libiconv` is used instead, by passing `"--with-iconv=${libiconvReal}"`. Maybe it would be cleaner to always use `libiconv`, which should give us the same implementation on all platforms, but at least it doesn't seem to imply any broken functionality.
