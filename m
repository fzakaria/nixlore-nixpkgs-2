From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.apache-beam` build failure on x86_64-linux as of `cf73a86c`
Date: Fri, 11 Aug 2023 06:14:55 +0000
Message-ID: <248445.c1674256519@nixpkgs.nixlore.dev>
In-Reply-To: <248445@nixpkgs.nixlore.dev>
References: <248445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248445#issuecomment-1674256519
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not fixable until https://github.com/apache/beam/issues/27221 is resolved upstream. We updated pandas and beam has not. I tried to fix it quickly but soon realized the changes need more time to implement properly. The main issue is that beam essentially leaks panda's API by decorating it, and many things have been removed in the new version of pandas.
