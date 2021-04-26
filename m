From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cache manual results only for pushes
Date: Mon, 26 Apr 2021 08:08:40 +0000
Message-ID: <120555.rc620065471@nixpkgs.nixlore.dev>
In-Reply-To: <120555.rc619747466@nixpkgs.nixlore.dev>
References: <120555@nixpkgs.nixlore.dev> <120555.rc619747466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120555#discussion_r620065471
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
> @@ -1,9 +1,8 @@
>  name: "Build NixOS manual"
>  
> -permissions: read-all
> -
>  on:
> -  pull_request_target:
> +  push:

Release branch doesn't really see that many changes to it's docs/options after branch off. IMO hydra is sufficient for stable, it's unstable where the docs breakage was reasonably common.

PRs targeting staging would likely timeout frequently with mass rebuilds. Any errors missed in the initial PR on staging are caught by the action in the staging-next -> master PR.
