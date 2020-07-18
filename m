From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sat, 18 Jul 2020 06:05:52 +0000
Message-ID: <93365.rc456754938@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456686539@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456686539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456754938
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  spacevimdir = writeTextDir "/init.toml" config;
> +
> +  spacevim = mkDerivation {
> +    name = "spacevim";
> +    src = fetchFromGitHub {
> +      owner = "SpaceVim";
> +      repo = "SpaceVim";
> +      rev = "c937c0e2fd37207c36c8c5e53b36c41d7222fee6";

`name` should indeed not be used anymore. When using a commit (rather than a release tag), there are still diverging conventions, but they all seem to share that the version should contain the commit date in the form `YYYY-MM-DD` and that `unstable` should be used somewhere. My preferred flavor:

```
pname = "spacevim";
version = "unstable-YYYY-MM-DD"
```

(where you fill `YYYY-MM-DD`).

I also agree with @skykanin  that, unless the latest release is very old, using a tagged version is highly preferred.
