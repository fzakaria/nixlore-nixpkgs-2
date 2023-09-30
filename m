From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sat, 30 Sep 2023 23:29:52 +0000
Message-ID: <258236.rc1342019579@nixpkgs.nixlore.dev>
In-Reply-To: <258236.patch.2d97d78d9d55@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev> <258236.patch.2d97d78d9d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1342019579
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/roam-research/common.nix b/pkgs/applications/office/roam-research/common.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.0.18";
> +in
> +{
> +  inherit pname version;
> +  sources = {
> +    x86_64-darwin = fetchurl {
> +      sha256 = "sha256-jyFNH3qrgrsftExL/b2t8bY3W3fYVz+Gp11AuaIMxbg=";
> +      url = "https://roam-electron-deploy.s3.us-east-2.amazonaws.com/Roam+Research-${version}.dmg";

```suggestion
      url = "https://roam-electron-deploy.s3.us-east-2.amazonaws.com/Roam+Research-${version}.dmg";
      hash = "sha256-jyFNH3qrgrsftExL/b2t8bY3W3fYVz+Gp11AuaIMxbg=";
```

Also `sha256 -> hash` for the others.
