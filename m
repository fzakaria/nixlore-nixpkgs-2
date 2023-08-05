From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-28
Date: Sat, 05 Aug 2023 05:32:08 +0000
Message-ID: <245935.c1666397781@nixpkgs.nixlore.dev>
In-Reply-To: <245935@nixpkgs.nixlore.dev>
References: <245935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245935#issuecomment-1666397781
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Just wanted to give you a heads up that python-acoustic's test fail after the Pandas 2 update.

It looks related to https://github.com/pandas-dev/pandas/issues/50051, and pandas has made some changes to how they do date parsing. I can't make heads or tails of it, and I noticed that the `cirrus` data files can contain a mixture of date formats (e.g. some dates are like m/dd/yyyy with the month first and not zero-padded, while others could be like dd/mm/yyyy with the month zero padded), so I'm not sure how to fix it.
