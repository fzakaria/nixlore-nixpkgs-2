From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitlab: add deepClone, fetchSubmodules, leaveDotGit arguments
Date: Thu, 22 Jul 2021 10:59:33 +0000
Message-ID: <131047.rc674695746@nixpkgs.nixlore.dev>
In-Reply-To: <131047.patch.94848bd43075@nixpkgs.nixlore.dev>
References: <131047@nixpkgs.nixlore.dev> <131047.patch.94848bd43075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131047#discussion_r674695746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,22 +1,28 @@
> [...]
> +  fetcherArgs = (if useFetchGit then {
> +    inherit rev deepClone fetchSubmodules leaveDotGit;
> +    url = "https://${domain}/${slug}.git";
> +  } else {
> +    inherit name;
> +    url = "https://${domain}/api/v4/projects/${escapedSlug}/repository/archive.tar.gz?sha=${escapedRev}";
> +    meta.homepage = "https://${domain}/${slug}/";
> +  });

```suggestion
  }) // removeAttrs args [ "domain" "owner" "group" "repo" "rev" ] // { inherit name; };
```
