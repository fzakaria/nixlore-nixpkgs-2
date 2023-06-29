From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Thu, 29 Jun 2023 12:05:17 +0000
Message-ID: <220325.rc1246529656@nixpkgs.nixlore.dev>
In-Reply-To: <220325.r1505149336@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.r1505149336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1246529656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-elasticsearch-worker/update-vendorHash.sh b/pkgs/applications/version-management/gitlab/gitlab-elasticsearch-worker/update-vendorHash.sh
> @@ -0,0 +1,17 @@
> [...]
> +sed -i 's/vendorSha256.*$/vendorSha256 = "0000000000000000000000000000000000000000000000000000";/g' "${defaultnix}"
> +
> +# Try to build
> +echo "Trying to build ${defaultnix}" >&2
> +# Hash was wrong so get the proper one
> +correctHash="$(grep got: <<<"$(nix-build ../../../../.. -A ${attr} 2>&1 || :)" | awk '{print $2}' | xargs nix hash to-base32)"
> +# Add the hash into the file
> +sed -i "s/vendorSha256.*$/vendorSha256 = \"${correctHash}\";/g" "${defaultnix}"

```suggestion
```
