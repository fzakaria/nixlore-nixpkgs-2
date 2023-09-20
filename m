From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Wed, 20 Sep 2023 06:29:23 +0000
Message-ID: <255783.c1727049340@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-1727049340
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going back to this issue, I think this is how k3s is designed. Quoting from [the docs](https://docs.k3s.io/upgrades/killall):

> To allow high availability during upgrades, the K3s containers continue running when the K3s service is stopped.
> 
> To stop all of the K3s containers and reset the containerd state, the k3s-killall.sh script can be used.

However, I agree that nixos could provide an option to add that killall as a pre-poweroff hook.
