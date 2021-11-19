From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Fri, 19 Nov 2021 15:14:34 +0000
Message-ID: <146430.rc753279982@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc752466949@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc752466949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r753279982
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-sdk/default.nix b/pkgs/development/python-modules/glean-sdk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-X2p6KQnEB6ZHdCHGFVEoEMiI+0R2vfGqel+jFKTcx74=";
> +  };
> +
> +  patches = [
> +    # Fix the environment for spawned process
> +    # https://github.com/mozilla/glean/pull/1542
> +    ./pr-1542.patch

That's what I did originally, but then changed course for the following reasons:
  1. patch is in a user fork. There is no guarantee that this branch is going to be alive tomorrow. It's quite possible that the branch will be deleted, and github will eventually return "not found" for the revision.
  2. whole patch from that PR is not applied correctly, it has conflicts.

So I think it's totally fine to just include this small patch, it will be removed on the next update.
