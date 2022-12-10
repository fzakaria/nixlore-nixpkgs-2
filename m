From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Sat, 10 Dec 2022 20:41:32 +0000
Message-ID: <176950.rc1045134569@nixpkgs.nixlore.dev>
In-Reply-To: <176950@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1045134569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab-fetch-private.nix b/nixos/tests/gitlab-fetch-private.nix
> @@ -0,0 +1,371 @@
> [...]
> +      test = ''
> +        gitlab.succeed(
> +            "curl -isSf http://gitlab | grep -i location | grep http://gitlab/users/sign_in"
> +        )
> +        gitlab.succeed(
> +            "${pkgs.sudo}/bin/sudo -u gitlab -H gitlab-rake gitlab:check 1>&2"
> +        )
> +        gitlab.succeed(

I would prefer for the client to be in a separate node. It's just slightly more true to real use.
