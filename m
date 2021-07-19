From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added Telescope, a w3m-like gemini client
Date: Mon, 19 Jul 2021 15:45:49 +0000
Message-ID: <130630.rc672418178@nixpkgs.nixlore.dev>
In-Reply-To: <130630.patch.6671b113bd3a@nixpkgs.nixlore.dev>
References: <130630@nixpkgs.nixlore.dev> <130630.patch.6671b113bd3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130630#discussion_r672418178
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/telescope/default.nix b/pkgs/applications/networking/browsers/telescope/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "telescope";
> +  version = "0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "omar-polo";
> +    repo = "telescope";
> +    rev = "87e3e8018ef2858201ca3641eff06e130ea3ccd9";

It looks like you're not fetching the release specified in the `version` attribute, but instead an unstable commit.
```suggestion
    rev = version;
```
When using this, `fetchFromGitHub` will fetch the specified version from the upstream release tags.
