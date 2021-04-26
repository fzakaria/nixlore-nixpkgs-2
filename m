From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cache manual results only for pushes
Date: Mon, 26 Apr 2021 08:33:46 +0000
Message-ID: <120555.rc620083966@nixpkgs.nixlore.dev>
In-Reply-To: <120555.rc619747466@nixpkgs.nixlore.dev>
References: <120555@nixpkgs.nixlore.dev> <120555.rc619747466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120555#discussion_r620083966
X-GitHub-Login: Mic92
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

Yes. Mass-rebuilds is something you want to avoid in github actions. Especially without caching.
