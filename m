From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Woo crashes when compiled
Date: Mon, 28 Aug 2023 20:11:00 +0000
Message-ID: <252016.c1696342491@nixpkgs.nixlore.dev>
In-Reply-To: <252016@nixpkgs.nixlore.dev>
References: <252016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252016#issuecomment-1696342491
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi [autrimpo](https://github.com/autrimpo) - this is a bug in Woo caused by using mutation functions on a string literal. I was able to fix it with a [patch](https://github.com/Uthar/woo-repro/commit/1be6991d8198efa5cf1384f2fbf6649a4dc04ec4): you can test by running `nix run github:uthar/woo-repro?rev=1be6991d8198efa5cf1384f2fbf6649a4dc04ec4`. 

It also happens using regular sbcl with quicklisp. So I submitted a patch to upstream: https://github.com/fukamachi/woo/pull/106

> Thank you for the new Lisp infrastructure, it's much more pleasant to work with!

I'm glad you're enjoying it :-)
