From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfsw: init at 20211225
Date: Thu, 27 Jul 2023 03:19:14 +0000
Message-ID: <245647.rc1275687501@nixpkgs.nixlore.dev>
In-Reply-To: <245647.patch.cd68dbf4c1a0@nixpkgs.nixlore.dev>
References: <245647@nixpkgs.nixlore.dev> <245647.patch.cd68dbf4c1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245647#discussion_r1275687501
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jfsw/default.nix b/pkgs/games/jfsw/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "jfsw";
> +  version = "stable-20211225";
> +
> +  src = fetchFromGitHub {
> +    owner = "jonof";
> +    repo = "jfsw";
> +    # version name confuses git
> +    rev = "426fc188a9b7fdf140d7b5292c4ecd2ada6f8185";

```suggestion
    rev = "refs/tags/${finalAttrs.version}";
```
We can solve this by explicitly indicating the tag as `refs/tags/version`.
