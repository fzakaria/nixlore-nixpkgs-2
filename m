From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Wed, 31 May 2023 19:06:45 +0000
Message-ID: <176950.rc1212187001@nixpkgs.nixlore.dev>
In-Reply-To: <176950.r1453966893@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.r1453966893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1212187001
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab-fetch-private.nix b/nixos/tests/gitlab-fetch-private.nix
> @@ -0,0 +1,374 @@
> +# This test runs gitlab and performs the following tests:
> +# - Create a user
> +# - Create personal access tokens
> +# - Download the repository
> +#   - over the API (fetchzip/-url/curl, https)
> +#   - over Git (fetchgit, https)
> +#
> +# Based on ./gitlab.nix

We can actually reuse a lot of test setup nowadays as tests parameters can be composed using the module system, but this would be an architecturally new thing to do and should be done with caution, and the resulting test support code needs an individual test and some expectation management, communication with gitlab maintainers. Feels like a lot to ask for, but if you're up for it... Let's call it a nice to have.
