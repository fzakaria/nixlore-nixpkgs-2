From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cache manual results only for pushes
Date: Sun, 25 Apr 2021 04:25:59 +0000
Message-ID: <120555.rc619747599@nixpkgs.nixlore.dev>
In-Reply-To: <120555.rc619687634@nixpkgs.nixlore.dev>
References: <120555@nixpkgs.nixlore.dev> <120555.rc619687634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120555#discussion_r619747599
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
> +  pull_request:

Currently this change will start building the manuals on future release branches, would need to be updated to keep the original behaviour of only building master.

```
push:
   branches:
      - master
```
Edit: didn't refresh before posting.
