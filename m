From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Fri, 06 Aug 2021 14:24:38 +0000
Message-ID: <100419.c894297827@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-894297827
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to https://github.com/OpenSMTPD/OpenSMTPD/#setup-historical-interface it's an “historical interface,” which explains why it's not included by default.
> 
> That being said, it sounds like we could have it by just adding a symlink to the opensmtpd derivation's build. Does someone want to submit a PR adding it?

This should the best solution for opensmtpd to fix this issue. I guess that we could compile makemap from its source in opensmtpd and link the result in the final package of opensmtpd.

I may first do that for the sendmail package, since that is what I need. I am just wondering if it makes sense, since the doc states that makemap (in sendmail sources i guess)

> is not considered a "supported" part of version 8 sendmail
