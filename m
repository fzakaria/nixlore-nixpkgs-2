From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: make email optional
Date: Fri, 27 Jan 2023 15:12:10 +0000
Message-ID: <209165.rc1089073343@nixpkgs.nixlore.dev>
In-Reply-To: <209165.rc1062729236@nixpkgs.nixlore.dev>
References: <209165@nixpkgs.nixlore.dev> <209165.rc1062729236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209165#discussion_r1089073343
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
> @@ -20,16 +20,20 @@ let
> [...]
>          echo ${lib.escapeShellArg (lib.showOption prefix)}': If `github` is specified, `githubId` must be too.'
>          # Calling this too often would hit non-authenticated API limits, but this
>          # shouldn't happen since such errors will get fixed rather quickly
>          info=$(curl -sS https://api.github.com/users/${checkedAttrs.github})
>          id=$(jq -r '.id' <<< "$info")
>          echo "The GitHub ID for GitHub user ${checkedAttrs.github} is $id:"
>          echo -e "    githubId = $id;\n"
> +      '' ++ lib.optional (checkedAttrs.email == null && checkedAttrs.github == null && checkedAttrs.matrix == null) ''

I'm not sure I understand the mistake. The file header says that email and name are required https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L4 . I followed what it says.

IMO, this PR isn't complete if `maintainers-list.nix` keep the header with the email+name requirements, if the email is rendered optional.
