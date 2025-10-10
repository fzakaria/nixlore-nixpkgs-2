From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Fri, 10 Oct 2025 17:46:31 +0000
Message-ID: <176950.rc2421425275@nixpkgs.nixlore.dev>
In-Reply-To: <176950.r3325019250@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.r3325019250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r2421425275
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -875,6 +875,11 @@ This is used with GitLab repositories. It behaves similarly to `fetchFromGitHub`
>  
>  To use a specific GitLab instance, use `domain` (defaults to `"gitlab.com"`).
>  
> +Private repositories can be accessed by passing the argument `private = true`, and optionally setting a `varPrefix`. Credentials are then passed to `fetchFromGitLab` via environment variables in the Nix building process (nix-daemon in multi-user mode).
> +If `varPrefix` is unset, these are `NIX_GITLAB_PRIVATE_USERNAME` and `NIX_GITLAB_PRIVATE_PASSWORD`, and `NIX_EXAMPLE_GITLAB_PRIVATE_USERNAME` and `NIX_EXAMPLE_GITLAB_PRIVATE_PASSWORD` if `varPrefix = "EXAMPLE"`.
> +This allows you to use different credentials for different repositories or groups thereof.
> +As of now, GitLab [accepts](https://gitlab.com/gitlab-org/gitlab/-/issues/212953) any non-empty user name. The personal/project/group access token must be configured for the *Reporter* role or higher (the *Guest* role works only in [some cases](https://docs.gitlab.com/ee/user/permissions.html#project-members-permissions)) with the `read_api` [scope](https://docs.gitlab.com/ee/user/project/settings/project_access_tokens.html#scopes-for-a-project-access-token) if `fetchzip` is used as the underlying fetcher, or with the `read_repository` scope if the underlying fetcher is `fetchgit`.
> +Use both scopes simultaneously if either fetcher shall be usable. In multi-user mode, the credentials can be passed to the nix-daemon service via an `EnvironmentFile`. Note however that this makes the credentials available to all users on the system.

The documentation for this feature has a lot of room for improvement. Specifically the "As of now, Gitlab accepts" paragraph and the one after are wordy and hard to follow.
