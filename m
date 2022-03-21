From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Mon, 21 Mar 2022 15:23:26 +0000
Message-ID: <163522.c1074036111@nixpkgs.nixlore.dev>
In-Reply-To: <163522@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#issuecomment-1074036111
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > note, we only build the cli from now on as i think the other componentes are a bit irelevant to nixos
> 
> What if someone is running the server from NixOS? This will be a breaking change for them. Should we split the package into `-cli`, `-server` etc..?

At first, I did consider that. But the service is meant to be running inside the kubernetes cluster. I don't know of a case of running outside the Kubernetes cluster. Still if it ever makes sense who found the need can propose a new PR and validate everything as expected.

As it is now, only the aliases were removed. ArgoCD is still building everything and not just `cli`. Not very optimized. But still desirable to avoid unnecessary noise.
