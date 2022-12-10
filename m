From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.2.0 -> 2.2.1
Date: Sat, 10 Dec 2022 21:38:17 +0000
Message-ID: <205099.c1345389577@nixpkgs.nixlore.dev>
In-Reply-To: <205099@nixpkgs.nixlore.dev>
References: <205099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205099#issuecomment-1345389577
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I tried `Rack --version` it gave me:
> 
> ```
> Rack's resource directory "ion/res" does not exist. Make sure Rack is correctly installed and launched.
> ```
Here's what I think the cause of this error message is: The upstream code, from what I can tell, doesn't support a `--version` argument. 
https://github.com/VCVRack/Rack/blob/497d806356962a351987e5d5cfa92e9859b4ee79/adapters/standalone.cpp#L78
However, it does support a `-s` argument that sets the system directory that Rack will use for retrieving resources, so when you pass `--version` the part that Rack actually parses is `-sion` and therefore it tries to find its resources in a directory called `ion` (thus the error message about a directory called `ion/res`).

I found that I can also produce exactly the same error with `Rack -sion`.

I think that Rack should support a `--version` argument but I think we'd have to take that up with the VCV team; probably doesn't make much sense to patch it just for Nixpkgs.

I confirmed this error also occurs with Rack v2.2.0, so it wasn't introduced with this version.
