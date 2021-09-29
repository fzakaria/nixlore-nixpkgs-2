From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: Add secrets handling
Date: Wed, 29 Sep 2021 22:25:24 +0000
Message-ID: <139466.c930590496@nixpkgs.nixlore.dev>
In-Reply-To: <139466@nixpkgs.nixlore.dev>
References: <139466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139466#issuecomment-930590496
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I can offer a few advises because I've just implemented something like this for another module, but keep in mind that I don't know or use sssd.

The first problem I see is that `envsubst` expand empty (or missing) variables, this may not do what you want: in particular it can expand something that isn't a variable if the file contains a literal `$`. Is this a valid concern?
