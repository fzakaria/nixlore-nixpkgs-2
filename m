From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Tue, 18 Oct 2022 11:39:34 +0000
Message-ID: <186316.rc998092095@nixpkgs.nixlore.dev>
In-Reply-To: <186316.patch.acb22bd9f04d@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev> <186316.patch.acb22bd9f04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#discussion_r998092095
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/update.sh b/pkgs/servers/matrix-appservice-discord/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +curl -O "$src/yarn.lock"
> +yarn_sha256=$(prefetch-yarn-deps yarn.lock)
> +popd
> +
> +curl -O "$src/package.json"
> +cat > pin.json << EOF
> +{
> +  "version": "$version",

The `v` should be stripped from the tag here, as it causes an incorrect `version` and `rev` (which is causing the build to fail as of now).
