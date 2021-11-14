From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bsdiff: security and bug fixes
Date: Sun, 14 Nov 2021 20:13:48 +0000
Message-ID: <145955.rc748902734@nixpkgs.nixlore.dev>
In-Reply-To: <145955.patch.200ffaa0727c@nixpkgs.nixlore.dev>
References: <145955@nixpkgs.nixlore.dev> <145955.patch.200ffaa0727c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145955#discussion_r748902734
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bsdiff/CVE-2020-14315.patch b/pkgs/tools/compression/bsdiff/CVE-2020-14315.patch
> @@ -0,0 +1,384 @@
> [...]
> ++}
> ++
> ++static inline off_t
> ++add_off_t(off_t a, off_t b)
> ++{
> ++	off_t result;
> ++
> ++#if __GNUC__ >= 5 || \

This trailing `\` surely isn't correct? Frankly the fact this patch had to be modified at all is suspicious; __has_builtin etc are extremely pervasive...
