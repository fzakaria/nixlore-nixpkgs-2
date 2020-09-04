From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Fri, 04 Sep 2020 00:14:25 +0000
Message-ID: <91121.c686827383@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-686827383
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue @jonringer encountered and went down a rabbit hole of other issues, all of which related to the keyDir logic being incorrect and useless. I also implemented retry logic into the curl-based tests and removed the brittle httpd/nginx reload waiters.

Oh, I also converted the tests to make use of the result of node.succeed() and Python 3.6 f-strings
