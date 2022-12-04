From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-various,calicoctl,confd-calico: init at 3.24.5
Date: Sun, 04 Dec 2022 10:53:54 +0000
Message-ID: <203932.c1336378252@nixpkgs.nixlore.dev>
In-Reply-To: <203932@nixpkgs.nixlore.dev>
References: <203932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203932#issuecomment-1336378252
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We need to specify `ldflags` for all packages: the complicated part is that they [differ a lot](https://github.com/projectcalico/calico/search?q=ldflags). The bare minimum should be `[ "-s" "-w" ]` as per #177698.
> 
> I like the idea of trusting and relying on sane defaults instead of boilerplate, and the end goal of your linked issue will not require this explicit `ldflags` attr. (so adding it now will make this quickly vestigial.) I have also merged a number of go derivations without this, and you are the first person that has asked, but if you feel strongly, I am not opposed.

That's not a requirement per se, and I'm merely suggesting changes, sorry if that wasn't clear :). The thing is that unstripped binaries do consume, albeit small, but still space, not to mention the longer execution time (this also has a tiny impact on overall speed, but still). Given the age of that issue, I believe we are not going to see it resolved in the near future. In my opinion it would be better to do what's possible to follow "best practices" now from the maintainer's standpoint. When that issue will eventually gets resolved, I'm sure that there will be a tree-wide removal of these flags anyway.
