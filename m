From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: use native remove-references-to when cross compiling statically-linked library
Date: Mon, 19 Sep 2022 16:43:33 +0000
Message-ID: <190252.c1251271536@nixpkgs.nixlore.dev>
In-Reply-To: <190252@nixpkgs.nixlore.dev>
References: <190252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190252#issuecomment-1251271536
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heh, that should definitely be spliced as far as I know... Why is it not?

Because it's not in a `*BuildInputs` list.  Splicing can't know which platform a package that's just interpolated into the builder is supposed to be for, so it just defaults to pkgsHostTarget.
