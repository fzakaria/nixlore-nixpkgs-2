From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: add which to nativeBuildInputs
Date: Wed, 03 Jun 2020 00:48:56 +0000
Message-ID: <89343.c637889631@nixpkgs.nixlore.dev>
In-Reply-To: <89343@nixpkgs.nixlore.dev>
References: <89343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89343#issuecomment-637889631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it should be part of `checkInputs` since it is only optionally required by `extracttest`:

https://github.com/megastep/makeself/search?q=which&unscoped_q=which

but since it is `|| return`ed there

https://github.com/megastep/makeself/blob/6a9d0e4e3598c897f7571ed5e5e6ca798727316f/test/extracttest#L42

it cannot cause the failure.

Maybe something to do with https://github.com/megastep/makeself/issues/212
