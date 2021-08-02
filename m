From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Mon, 02 Aug 2021 03:44:24 +0000
Message-ID: <108101.c890688894@nixpkgs.nixlore.dev>
In-Reply-To: <108101@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#issuecomment-890688894
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada This is used in the implementation of `substitute`, `substituteInPlace`, `substituteAll`, and `substituteAllInPlace`, which in turn are used in the implementation of thousands of packages in nixpkgs and many packages outside nixpkgs. Although it is a mistake to use these on binary files, we want to *detect* this mistake, not just allow it to silently corrupt your files.
