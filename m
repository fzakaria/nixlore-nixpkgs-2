From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Tue, 02 Nov 2021 03:04:46 +0000
Message-ID: <141296.rc740689337@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc735124110@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc735124110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r740689337
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/update.sh b/pkgs/misc/emulators/rpcs3/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +    echo "ERROR: Not in the rpcs3 folder"
> +    exit 1
> +fi
> +
> +export TMPDIR=$(mktemp -d)
> +cd "$TMPDIR"
> +
> +# Can't use the GH API because rate limits, do it from the actual repo.

I've changed it to this behemoth, is that better? I can commit this after work.
```bash
PAYLOAD=$(jq -cn --rawfile query /dev/stdin '{"query": $query}' <<EOF | curl -s -H "Authorization: bearer $GITHUB_TOKEN" -d '@-' https://api.github.com/graphql
{
  repository(owner: "RPCS3", name: "rpcs3") {
    branch: ref(qualifiedName: "refs/heads/master") {
      target {
        oid
        ... on Commit {
          history {
            totalCount
          }
        }
      }
    }

    tag: refs(refPrefix: "refs/tags/", first: 1, orderBy: {field: TAG_COMMIT_DATE, direction: DESC}) {
      nodes {
        name
      }
    }
  }
}
EOF
)
```
