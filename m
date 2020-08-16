From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Sun, 16 Aug 2020 07:36:48 +0000
Message-ID: <94537.c674492527@nixpkgs.nixlore.dev>
In-Reply-To: <94537@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#issuecomment-674492527
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Thank you for reviewing.
PySpread runs Python expressions users have written inside the cells, and people may want to write those expressions with different versions of Python interpreter.

Users may also want extra packages when writing those expressions. Since `pip install` (the usual way for PySpread to install packages for users) won't work in NixOS, I set an argument for users to specify their custom package set.

There is also an API to be imported in python scripts, and that's the reason I preserve pyspread-unwrapped.
