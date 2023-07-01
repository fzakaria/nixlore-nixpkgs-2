From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: set extraDomainNames for acme
Date: Sat, 01 Jul 2023 06:09:04 +0000
Message-ID: <239982.c1615535459@nixpkgs.nixlore.dev>
In-Reply-To: <239982@nixpkgs.nixlore.dev>
References: <239982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239982#issuecomment-1615535459
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it make sense to just have caddy ping your mail server when new certificates are available? 

That would be great but I do not think caddy is able to do that.

> does this merge properly if you have multiple virtual hosts using the same useACMEHost value?
> Really the useACMEHost was added a workaround to avoid building caddy with plugins.

What is this use case? From the description you added for `useACMEHost` option and the above lines, it seems that you want to use a wildcard cert (dns-01 challenge) for multiple domains with caddy.  That is also a quite less common use case.  Since this PR is based on the nginx module, does the nginx module support that?

That said, it is possible to change this PR to properly merge domains.  However, I consider my implementation inelegant.

This is more complicate than I thought, and I do not have enough time for it. So I will close this PR.

Thanks for your review.
