From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add optional support for XOAUTH2 authentication method
Date: Sun, 04 Jun 2023 17:18:44 +0000
Message-ID: <235148.c1575645213@nixpkgs.nixlore.dev>
In-Reply-To: <235148@nixpkgs.nixlore.dev>
References: <235148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235148#issuecomment-1575645213
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.

I tried using
```
AuthMechs PLAIN
```
in my `.mbsyncrc`, but then `mbsync` complains:
```
IMAP error: selected SASL mechanism(s) not available;
   selected: PLAIN
   available: EXTERNAL XOAUTH2
```

I think this is because this PR overwrites the SASL lib dir, which only provides XOAUTH2. Could that be?

Further, I realized the XOAUTH2 is obsolete: See http://www.iana.org/assignments/sasl-mechanisms/sasl-mechanisms.xhtml.

At the moment, I need to use the override to be able to use `mbsync`. I would think this also affects others.
