From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: build from source
Date: Thu, 14 Sep 2023 00:35:19 +0000
Message-ID: <254423.rc1325206692@nixpkgs.nixlore.dev>
In-Reply-To: <254423.patch.b74412f7419d@nixpkgs.nixlore.dev>
References: <254423@nixpkgs.nixlore.dev> <254423.patch.b74412f7419d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254423#discussion_r1325206692
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -0,0 +1,180 @@
> [...]
> +      yarn config --offline set yarn-offline-mirror $electronOfflineCache
> +      fixup_yarn_lock yarn.lock
> +      yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
> +    )
> +
> +    (
> +      cd ..
> +      PATH=$PATH:${lib.makeBinPath [ jq git ]}

This is a neat idiom I never thought of :slightly_smiling_face:
