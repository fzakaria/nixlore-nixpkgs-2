From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Fri, 06 Aug 2021 13:35:07 +0000
Message-ID: <100419.c894264887@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-894264887
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that makemap is expected to be supplied with sendmail (or equivalent opensmtpd).

Refs :
1) https://linux.die.net/man/8/makemap (man page linked to sendmail)
    The makemap command appeared in 4.4BSD. 

2) https://man.openbsd.org/makemap.8 (this man page is linked to smptd)
    "makemap command first appeared in OpenBSD 4.6 as a replacement for the equivalent command shipped with sendmail."

3) https://www.cs.ait.ac.th/~on/O/oreilly/tcpip/sendmail/ch33_02.htm
    "The makemap program is supplied in source form with V8 sendmail. It may be supplied in pre-compiled form by your vendor"

It's hard to find makemap sources, but a binary ELF can be found at least in the deb package 

http://archive.ubuntu.com/ubuntu/pool/universe/s/sendmail/sendmail-bin_8.15.2-20_amd64.deb

after unarchiving, we get it here

sendmail-bin_8.15.2-20_amd64/data.tar/usr/sbin/makemap
