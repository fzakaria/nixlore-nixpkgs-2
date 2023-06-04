From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rye: unstable-2023-04-23 -> 0.6.0
Date: Sun, 04 Jun 2023 08:46:43 +0000
Message-ID: <235615.rc1216410835@nixpkgs.nixlore.dev>
In-Reply-To: <235615.rc1214562242@nixpkgs.nixlore.dev>
References: <235615@nixpkgs.nixlore.dev> <235615.rc1214562242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235615#discussion_r1216410835
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -9,24 +11,40 @@
> [...]
> -    owner = "mitsuhiko";
> -    repo = "rye";
> -    rev = "b3fe43a4e462d10784258cad03c19c9738367346";
> -    hash = "sha256-q9/VUWyrP/NsuLYY1+/5teYvDJGq646WbMXptnUUUyw=";
> +  src = fetchgit {
> +    url = "https://github.com/mitsuhiko/${pname}.git";
> +    rev = version;
> +    # One of the tests runs git command so we need .git directory there

Yes, you can either disable this specific test
```nix
cargoTestFlags = [
  "-- --skip=utils::test_is_inside_git_work_tree::test_is_inside_git_work_tree_true"
];
```

or keep the `.git` folder. For this, you can still use `fetchFromGithub` and use `leaveDotGit`.
