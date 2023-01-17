From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Adding MKL support
Date: Tue, 17 Jan 2023 05:51:57 +0000
Message-ID: <210977.c1384867711@nixpkgs.nixlore.dev>
In-Reply-To: <210977@nixpkgs.nixlore.dev>
References: <210977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210977#issuecomment-1384867711
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe your running into this situation: https://www.jyotirmoy.net/posts/2021-10-03-r-mkl-openmp.html. An additional override `R = R.overrideAttrs (_: {MKL_THREADING_LAYER="GNU";});` will get it through the tests if it is. Some care will be needed to do this when you use the binary later too.
