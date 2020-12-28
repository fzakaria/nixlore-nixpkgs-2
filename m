From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: fix build on darwin (#107768)
Date: Mon, 28 Dec 2020 16:37:23 +0000
Message-ID: <107813.rc549409737@nixpkgs.nixlore.dev>
In-Reply-To: <107813.patch.7567eeacbab3@nixpkgs.nixlore.dev>
References: <107813@nixpkgs.nixlore.dev> <107813.patch.7567eeacbab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107813#discussion_r549409737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/bash-completion/default.nix b/pkgs/shells/bash/bash-completion/default.nix
> @@ -11,11 +11,13 @@ stdenv.mkDerivation rec {
> [...]
> -    rev = version;
> -    sha256 = "0m3brd5jx7w07h8vxvvcmbyrlnadrx6hra3cvx6grzv6rin89liv";
> +  # Using fetchurl because fetchGithub or fetchzip will have trouble on
> +  # e.g. APFS filesystems (macOS) because of non UTF-8 characters in some of the
> +  # test fixtures that are part of the repository.
> +  # See discussion in https://github.com/NixOS/nixpkgs/issues/107768
> +  src = fetchurl {
> +    url    = "https://github.com/scop/" + pname + "/releases/download/" + version + "/bash-completion-" + version + ".tar.xz";

```suggestion
    url    = "https://github.com/scop/${pname}/releases/download/${version}/bash-completion-${version }.tar.xz";
```
