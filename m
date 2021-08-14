From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 14 Aug 2021 23:41:26 +0000
Message-ID: <133984.rc689005070@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.d633b3bc1d5b@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.d633b3bc1d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r689005070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/pages.nix b/pkgs/applications/version-management/sourcehut/pages.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-z9w8v5e6LY6VUEczltyD55KEUUH7Gw1vUO00KPmT+D8=";
> +  };
> +
> +in
> +buildGoModule {
> +  inherit src version;
> +  pname = "pagessrht";

```suggestion
buildGoModule rec {
  pname = "pagessrht";
  version = "0.4.8";

  src = fetchFromSourcehut {
    owner = "~sircmpwn";
    repo = "pages.sr.ht";
    rev = version;
    sha256 = "sha256-z9w8v5e6LY6VUEczltyD55KEUUH7Gw1vUO00KPmT+D8=";
  };

```
