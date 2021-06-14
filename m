From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport action: run only when the label starts with 'backport'
Date: Mon, 14 Jun 2021 12:39:34 +0000
Message-ID: <126825.rc650909475@nixpkgs.nixlore.dev>
In-Reply-To: <126825.rc650900364@nixpkgs.nixlore.dev>
References: <126825@nixpkgs.nixlore.dev> <126825.rc650900364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126825#discussion_r650909475
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -5,7 +5,7 @@ on:
>  jobs:
>    backport:
>      name: Backport Pull Request
> -    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == true
> +    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == true && (github.event_name != 'labeled' || startsWith('backport', github.event.label.name))

`github.event_name != 'labeled'` will be `true` then
