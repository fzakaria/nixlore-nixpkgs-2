From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Fri, 25 Mar 2022 21:17:45 +0000
Message-ID: <147388.rc835615391@nixpkgs.nixlore.dev>
In-Reply-To: <147388.rc832752503@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.rc832752503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r835615391
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "0.3.0";
> +  tag = "v${version}";
> +  commit = "c8d17bef976649e4dc2428c14c39e30a0f846552";
> +
> +  src = fetchFromGitHub {
> +    owner = "argoproj-labs";
> +    repo = "argocd-autopilot";
> +    rev = "${tag}";

> I'm fine with either, just tell me which one should I leave in this PR (we can always add back the commit later though).

I am with you, but the call is basically from who merges it.

In the last update of ArgoCD I dropped it, but on @thiagokokada  comments I added it.

In the end, a updateScript will be needed for this package as long as we have different hashes, so may vote for now will probably rest on maintain this with commit and maintain some "default" for argo-* expressions.
