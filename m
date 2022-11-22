From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Tue, 22 Nov 2022 22:32:15 +0000
Message-ID: <201248.c1324325136@nixpkgs.nixlore.dev>
In-Reply-To: <201248@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#issuecomment-1324325136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * contain an old version of openssl (OpenSSL 1.0.1f 6 Jan 2014; from this [Ubuntu deb](http://ch.archive.ubuntu.com/ubuntu/pool/main/o/openssl/libssl-dev_1.0.1f-1ubuntu2_amd64.deb)) and an old version of curl (looks manually compiled, full curl 7.55.0-DEV, incl. telnet, imap, ftp, etc.). Both are statically linked. They are used for sending telemetry with e.g. the number of pages printed and similar properties (but not user name or other personal identifyable information) to Google Analytics. This is properly documented in the README,

Can we just remove those very outdated and insecure libraries? Also with current laws such things must be opt-in rather than opt-out.

> * What should be the default paper size?
>   `region = "Global"` (a misnomer) is Letter, while `region = "EU"` (also a misnomer) is A4. (This can be seen when diffing the 2 .deb files, which are exactly the same but the default page size in the PPD files)

I am biased and would choose A4 which also sometimes happens when your display language is German but often the default is letter.
