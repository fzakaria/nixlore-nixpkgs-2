From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Thu, 27 May 2021 20:54:52 +0000
Message-ID: <123972.c849935106@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-849935106
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer the reason I was pulling kernel packages from master was because on stable the specific versions of binutils and elfutils conflict with each other. Specifically, I was running into this [issue](https://wiki.gentoo.org/wiki/Binutils_2.32_upgrade_notes/elfutils_0.175:_unable_to_initialize_decompress_status_for_section_.debug_info) when I was compiling the `vendor-reset` kernel module. Master's stdenv had a more recent version of binutils, fixing this issue. Maybe binutils will be bumped in the next release (I have not checked on this).
