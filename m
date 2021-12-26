From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shtns: init at 3.5.1
Date: Sun, 26 Dec 2021 21:08:01 +0000
Message-ID: <151061.rc775285032@nixpkgs.nixlore.dev>
In-Reply-To: <151061.patch.ca888b3ac093@nixpkgs.nixlore.dev>
References: <151061@nixpkgs.nixlore.dev> <151061.patch.ca888b3ac093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151061#discussion_r775285032
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/shtns/default.nix b/pkgs/applications/science/physics/shtns/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "shtns";
> +  version = "v3.5.1";
> +
> +  src = fetchgit {
> +    url = "https://bitbucket.org/nschaeff/shtns";
> +    rev = "${version}";

```suggestion
    rev = "v${version}";
```
btw, you can set `rev = version;` directly when you don't need to include a versioning prefix.
