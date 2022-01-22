From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.manta: add completion
Date: Sat, 22 Jan 2022 20:05:32 +0000
Message-ID: <155921.rc790179943@nixpkgs.nixlore.dev>
In-Reply-To: <155921.patch.75902bb87339@nixpkgs.nixlore.dev>
References: <155921@nixpkgs.nixlore.dev> <155921.patch.75902bb87339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155921#discussion_r790179943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -199,6 +199,25 @@ let
> [...]
> +
> +        node ./lib/create_client.js
> +        echo "# node-manta tools v$(cat package.json | json version) completion" >> $completion_file
> +        echo $completion_cmds | xargs -n1 basename | sed -E 's/(.*)/#   \1(1)/' >> $completion_file
> +        echo "" >> $completion_file
> +        for cmd in $completion_cmds; do \
> +          $cmd --completion | grep -v '^#' >> $completion_file; \
> +        done

```suggestion
        completion_cmds=$(find ./bin -type f)

        node ./lib/create_client.js
        for cmd in $completion_cmds; do
          installShellCompletion --cmd $cmd --bash <($cmd --completion)
        done
```
the path already contains the version. Not sure what the other thing is but I don't think we need that.
