From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Sat, 12 Nov 2022 15:33:35 +0000
Message-ID: <200718.c1312507815@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1312507815
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aakropotkin 
> 
> > Mostly this cuts down boilerplate,
> 
> What was the boilerplate?
> 

In practice I usually pack a number of processing routines in the base functor. For example simplifying `././../foo/../bar` -> `../bar`. I also have markers in the base functor for "is this subtree locked?" and "make sure nobody uses `..` above basedir". I pack an instance of `filter =` to be used to pre-process dirs in some cases. 

Having that stuff centered around a common structure was helpful to me. 

Having said that those things might not be useful in Nixpkgs.
