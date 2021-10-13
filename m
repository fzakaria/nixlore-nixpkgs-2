From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Wed, 13 Oct 2021 11:22:00 +0000
Message-ID: <141480.rc727959038@nixpkgs.nixlore.dev>
In-Reply-To: <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r727959038
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +    name = "nzyme-${version}";
> +    version = "1.1.1";
> +
> +    builder = ./builder.sh;
> +
> +    src = fetchurl {
> +        url = "https://assets.nzyme.org/releases/nzyme-1.1.1.jar";

using template string helps updating.
```suggestion
        url = "https://assets.nzyme.org/releases/${pname}-${version}.jar";
```
