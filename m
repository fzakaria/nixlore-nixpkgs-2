From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: make email optional
Date: Thu, 05 Jan 2023 19:43:05 +0000
Message-ID: <209165.rc1062833425@nixpkgs.nixlore.dev>
In-Reply-To: <209165.rc1062730029@nixpkgs.nixlore.dev>
References: <209165@nixpkgs.nixlore.dev> <209165.rc1062730029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209165#discussion_r1062833425
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
> @@ -20,16 +20,20 @@ let
> [...]
>          # shouldn't happen since such errors will get fixed rather quickly
>          info=$(curl -sS https://api.github.com/users/${checkedAttrs.github})
>          id=$(jq -r '.id' <<< "$info")
>          echo "The GitHub ID for GitHub user ${checkedAttrs.github} is $id:"
>          echo -e "    githubId = $id;\n"
> +      '' ++ lib.optional (checkedAttrs.email == null && checkedAttrs.github == null && checkedAttrs.matrix == null) ''
> +        echo ${lib.escapeShellArg (lib.showOption prefix)}': At least one of `email`, `github` or `matrix` must be specified, so that users know how to reach you.'
> +      '' ++ lib.optional (checkedAttrs.email != null && lib.hasSuffix "noreply.github.com" checkedAttrs.email) ''

I see. In any case I think this check here is way too specific to have the desired effect. If we want to avoid people using unreachable emails, then we should do email validation (I'd love that). If we don't want to do that then it's better imo to just live with the fact that not all emails can be reached.
