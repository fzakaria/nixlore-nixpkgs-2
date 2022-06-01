From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNDC does not work for bind+dhcpd setups on NixOS 22.05
Date: Wed, 01 Jun 2022 12:14:24 +0000
Message-ID: <175624.c1143529713@nixpkgs.nixlore.dev>
In-Reply-To: <175624@nixpkgs.nixlore.dev>
References: <175624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175624#issuecomment-1143529713
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you mean reverting dhcpd to running as root

Oh no, I wasn't talking about reverting to DHCP as root. I went over the PR and related discussions, the decision to harden services makes sense.

> Do you mean the bind module? 

Not exactly... Changing the permissions of the file in the bind module is less preferred because
1. I'm only familiar with dhcpd, but things other than dhcpd might want to use the rndc key to update records.
2. the dhcpd user will not exist if only bind is enabled

I was suggesting adding bindReadOnlyPaths/readOnlyPaths to the dhcpd module. Does that sound good?
