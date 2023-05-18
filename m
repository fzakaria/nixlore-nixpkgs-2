From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Thu, 18 May 2023 02:11:28 +0000
Message-ID: <132646.c1552310509@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-1552310509
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was attempting to fix `nixos.tests.networking.hostname.explicitDomain` for ZHF and saw that seeminly this issue was fixed at some point but broke again in this build: https://hydra.nixos.org/build/208026588 on Feb 3rd. I bisected the changes and it seems it broke with fbfe290 introducing [nsncd](https://github.com/twosigma/nsncd) (assuming I bisected correctly).

I'm sort of piecing things together, from `man hostname`: 

>  The FQDN is the canonical name returned by gethostbyname2(2) when resolving the result of the gethostname(2) name. The DNS domain name  is  the  part after the first dot.

I browsed through the code and noticed `gethostbyname` and some others are not currently implemented, but from twosigma/nsncd#49 it seems @flokli you're working on that in nsncd. So perhaps this gets resolved when that does? I didn't see any mention of `gethostbyname2` in the project but maybe there is something equivalent that will resolve this issue/fix that test.
