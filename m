From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.ipfs: Fix startup after unclean shutdown.
Date: Thu, 09 Sep 2021 10:42:07 +0000
Message-ID: <137113.c915971749@nixpkgs.nixlore.dev>
In-Reply-To: <137113@nixpkgs.nixlore.dev>
References: <137113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137113#issuecomment-915971749
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case this is frequently caused by ipfs hanging. I am trying to figure out why it is getting stuck upstream in https://github.com/ipfs/go-ipfs/issues/8409. 

But unclean shutdowns can happen for any number if reasons, OOM kills, hard power off... One important fact is that the current NixOS module doesn't handle this gracefully. We need to solve this. 

I'm not 100% sure about this solution, still testing it out, but we do need something.
