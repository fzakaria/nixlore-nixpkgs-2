From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: init at 0.12.2
Date: Sun, 02 Apr 2023 14:53:19 +0000
Message-ID: <224355.rc1155326221@nixpkgs.nixlore.dev>
In-Reply-To: <224355.patch.3b19da79beb5@nixpkgs.nixlore.dev>
References: <224355@nixpkgs.nixlore.dev> <224355.patch.3b19da79beb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224355#discussion_r1155326221
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/memos/default.nix b/pkgs/servers/memos/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  frontent = stdenvNoCC.mkDerivation {
> +    inherit version;
> +    src = "${src}/web";
> +    name = "memos-web";
> +
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = "${src}/web/yarn.lock";
> +      sha256 = yarnData.sha256;

```suggestion
      sha256 = (import ./yarn.nix);
```
