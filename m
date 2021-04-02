From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Fri, 02 Apr 2021 17:36:11 +0000
Message-ID: <118340.rc606341420@nixpkgs.nixlore.dev>
In-Reply-To: <118340.patch.01e779757973@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev> <118340.patch.01e779757973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#discussion_r606341420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "43f297f36b21d68c34c5efa0ce1449dddb2e28753f80939cadf761ee7a2a0901";
> +  };
> +
> +  patches = [
> +    # https://github.com/qmk/qmk_cli/pull/48
> +    (fetchpatch {
> +      name = "remove-unused-install-requires.patch";
> +      url = "https://github.com/qmk/qmk_cli/pull/48/commits/75b6ada1feccfa5a9bc2bb07a4cc749ef40d02dd.patch";

```suggestion
      url = "https://github.com/dotlambda/qmk_cli/commit/75b6ada1feccfa5a9bc2bb07a4cc749ef40d02dd.patch";
```

We try to not fetch commits from PRs which could change and from repos where they are not part of any branch.
