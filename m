From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: init at 0.5.0
Date: Sat, 12 Dec 2020 09:02:52 +0000
Message-ID: <106483.rc541536990@nixpkgs.nixlore.dev>
In-Reply-To: <106483.rc541240919@nixpkgs.nixlore.dev>
References: <106483@nixpkgs.nixlore.dev> <106483.rc541240919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106483#discussion_r541536990
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = false;
> +
> +  subPackages = [ "cmd/flux" ];
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.VERSION=${version}" ];

Ideally the link to the upstream source would be mentioned in a comment to avoid future confusion. The rest of the diff looks good though, and since its a very common flag this is not very important. Just mentioning this for future PRs. If something needs explanation in the review, its usually best to explain it in a comment. [This](https://mtlynch.io/code-review-love/#4-answer-questions-with-the-code-itself) blog post argues the point very well.
