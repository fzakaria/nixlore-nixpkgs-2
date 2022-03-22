From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Tue, 22 Mar 2022 01:31:15 +0000
Message-ID: <163522.c1074590854@nixpkgs.nixlore.dev>
In-Reply-To: <163522@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#issuecomment-1074590854
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > note, we only build the cli from now on as i think the other componentes are a bit irelevant to nixos
> > 
> > 
> > What if someone is running the server from NixOS? This will be a breaking change for them. Should we split the package into `-cli`, `-server` etc..?
> 
> At first, I did consider that. But the service is meant to be running inside the kubernetes cluster. I don't know of a case of running outside the Kubernetes cluster. Still if it ever makes sense who found the need can propose a new PR and validate everything as expected.
> 
> As it is now, only the aliases were removed. ArgoCD is still building everything and not just `cli`. Not very optimized. But still desirable to avoid unnecessary noise.

Actually I'm not sure we're building everything, based on the subpackage, the build logs and looking at the Makefile quickly, the end result is just what's at https://github.com/argoproj/argo-cd/tree/master/cmd , i.e. the CLI.

Note: I already failed the test above once, by caching my result folder outside of NixOS.

However it is easy to remove the subpackages and build everything again.

But as @superherointj  said, keeping ArgoCD out of a cluster is unnecessarily complex work.
