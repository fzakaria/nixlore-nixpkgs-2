From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: init at 7.34.0
Date: Wed, 05 Apr 2023 11:44:26 +0000
Message-ID: <224810.rc1158399809@nixpkgs.nixlore.dev>
In-Reply-To: <224810.patch.2e601f71d7de@nixpkgs.nixlore.dev>
References: <224810@nixpkgs.nixlore.dev> <224810.patch.2e601f71d7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224810#discussion_r1158399809
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/brlcad/default.nix b/pkgs/applications/graphics/brlcad/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "brlcad";
> +  version = "7.34.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "BRL-CAD";
> +    repo = pname;
> +    rev = "refs/tags/rel-7-34-0";

```suggestion
    rev = "refs/tags/rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
```
