From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.einops tests are broken
Date: Sun, 26 Dec 2021 23:25:03 +0000
Message-ID: <152049.c1001255943@nixpkgs.nixlore.dev>
In-Reply-To: <152049@nixpkgs.nixlore.dev>
References: <152049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152049#issuecomment-1001255943
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the problem is in tests writing stuff to `HOME=$TMPDIR`, which may sometimes cause a specific test (`test_layers::test_torch_layer`) fail.
