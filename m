From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Mon, 09 Aug 2021 15:35:11 +0000
Message-ID: <100419.c895325125@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-895325125
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should the best solution for opensmtpd to fix this issue. I guess that we could compile makemap from its source in opensmtpd and link the result in the final package of opensmtpd.

I think there's a misunderstanding going on.

What I mean is that `smtpctl` already has all the source code needed to implement `makemap`'s functionality according to OpenSMTPD's readme. The only thing required is a `ln -s $out/bin/smtpctl $out/bin/makemap` in the builder.

So there should be no need for any additional sources, only to add a symlink to smtpctl from the makemap name. You can check that by running something like `sh -c 'exec -a makemap smtpctl'`
