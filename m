From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Fri, 25 Nov 2022 12:22:46 +0000
Message-ID: <176950.rc1032403994@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc1031924630@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc1031924630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1032403994
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,32 +1,62 @@
> [...]
> +      '' else ''
> +        # needed because fetchurl always sets --netrc-file if a netrcPhase is present
> +        touch netrc
> +
> +        cat > private-token <<EOF
> +        PRIVATE-TOKEN: ''$${varBase}PASSWORD
> +        EOF
> +        curlOpts="$curlOpts --header @./private-token"

GitLab can use HTTP Basic Authentication and a `.netrc` file *only* when used via Git (e.g. `forceFetchGit = true`).

https://docs.gitlab.com/ee/user/project/settings/project_access_tokens.html#project-access-tokens

> Use a project access token to authenticate:
>
>  *  With the [GitLab API](https://docs.gitlab.com/ee/api/index.html#personalprojectgroup-access-tokens).
>  *  With Git, when using HTTP Basic Authentication, use:
>     *   Any non-blank value as a username.
>     *   The project access token as the password.
>
> Project access tokens are similar to [group access tokens](https://docs.gitlab.com/ee/user/group/settings/group_access_tokens.html) and [personal access tokens](https://docs.gitlab.com/ee/user/profile/personal_access_tokens.html).

It needs a custom `PRIVATE-TOKEN` header for access via the GitLab API (`fetchzip`/`fetchurl`):
https://docs.gitlab.com/ee/api/#personalprojectgroup-access-tokens

I added a short clarification to the code and to the commit message.
