From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Thu, 14 Dec 2023 18:57:21 +0000
Message-ID: <239201.c1856413683@nixpkgs.nixlore.dev>
In-Reply-To: <239201@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#issuecomment-1856413683
X-GitHub-Login: nesteroff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I wonder if there's any way we can test this in a VM test, but time obviously is complicated : 🤔

Here is a test idea that came to my mind:
- Enabled systemd-resolved with DNSSEC.
- Setup a dummy domain name using a simple local DNS server with no DNSSEC.
- Enable systemd-timesyncd and use the dummy domain as an NTP server.
- Enable debug log level in systemd-timesyncd and read the output.
- Without this patch it fails to resolve the domain name but when the patch is applied it successfully resolves it and tries to connect.

I’ve updated the commit with the test and rebased.
