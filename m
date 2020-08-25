From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Tue, 25 Aug 2020 16:42:20 +0000
Message-ID: <96180.rc476588333@nixpkgs.nixlore.dev>
In-Reply-To: <96180.rc476451077@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.rc476451077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r476588333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -1,32 +1,47 @@
> [...]
> -    owner = "sequoia-pgp";
> -    repo = pname;
> +  src = fetchgit {
> +    url = "https://gitlab.com/sequoia-pgp/sequoia.git";
>      rev = "v${version}";
> -    sha256 = "18acv0185y51yz6jwchi1vf701shz37z5qmnzpq6z419lpjdaskd";
> +    sha256 = "10ag8ry5bqbh9r0m5zj2rjw4z5288x6101ky3plvs9xyq5ahfwq1";
> +    # We wouldn't be able to have this with fetchFromGitLab

Correct. Previously there was a part of the `postPatch` that fixed some `git grep` commands in the original Makefiles. But I noticed there were more of these and I figured it'd be easier to `leaveDotGit` and have less such not absolutely necessary parts of the `patchPhase`.
