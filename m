From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.janeStreet{,_0_9_0}: join the ocamlPackages fix point, allowing overriding to work as expected
Date: Sat, 20 Feb 2021 12:51:54 +0000
Message-ID: <113696.c782641081@nixpkgs.nixlore.dev>
In-Reply-To: <113696@nixpkgs.nixlore.dev>
References: <113696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113696#issuecomment-782641081
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a look at those conditional version changes and they are not that big of a problem:

* Most are irreperably failing to evaluate and can be removed
* We can move the rest of the conditionals that do evaluate and build into the `janeStreet` 0.9 set

However, the warning is still not feasible, ~~as `liftJaneStreet` seems to be called multiple times if I'm not mistaken~~ unless I figure out how to add it without overriding.
