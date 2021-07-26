From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-nvfbc: init at 0.0.3
Date: Mon, 26 Jul 2021 14:31:06 +0000
Message-ID: <131172.rc676659978@nixpkgs.nixlore.dev>
In-Reply-To: <131172.patch.37810bc9a268@nixpkgs.nixlore.dev>
References: <131172@nixpkgs.nixlore.dev> <131172.patch.37810bc9a268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131172#discussion_r676659978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix b/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "obs-nvfbc";
> +  version = "0.0.3";
> +
> +  src = fetchFromGitLab {
> +    owner = "fzwoch";
> +    repo = "obs-nvfbc";
> +    rev = "v0.0.3";

```suggestion
stdenv.mkDerivation rec {
  pname = "obs-nvfbc";
  version = "0.0.3";

  src = fetchFromGitLab {
    owner = "fzwoch";
    repo = "obs-nvfbc";
    rev = "v${version}";
```
