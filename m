From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Sat, 20 Nov 2021 02:43:21 +0000
Message-ID: <146601.rc753623413@nixpkgs.nixlore.dev>
In-Reply-To: <146601.rc753598220@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev> <146601.rc753598220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#discussion_r753623413
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh b/pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh
> @@ -1,3 +1,4 @@
> +# shellcheck shell=bash

> alternative suggestion: we enforce a shellcheck check for all changed files and forbid that it is broken.

That would be excellent. What would be an acceptable mechanism for enforcing that? If I understand the documentation, running `pre-commit run --remote-branch ${{ github.event.pull_request.base.ref }}` on a PR should check the shell scripts which have changed in the current PR.
