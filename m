From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Fri, 21 May 2021 10:44:03 +0000
Message-ID: <89178.c845860640@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#issuecomment-845860640
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really good to see this merged. I'm currently specifying the recommended `smtpd_tls_chain_files` manually instead of using this module's TLS options, but would like to be able to just rely on it Doing The Right Thing.

I agree about disabling client certificates: using TLS at all for mail is opportunistic, and we have DKIM/DMARC for authenticating domains. Currently the only use I'm aware of for client certificates is authentication by MUAs. While I'd love to exist in a time where mutual TLS is mandatory between mail servers, we aren't nearly there yet, and Postfix recommends sane defaults for good deliverability. Regardless of whether servers *should* accept them, the least tested code path is the one with the most bugs. :)
