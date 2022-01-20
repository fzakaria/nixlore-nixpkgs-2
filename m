From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abricotine: init at 1.0.0
Date: Thu, 20 Jan 2022 19:02:59 +0000
Message-ID: <148175.rc789069380@nixpkgs.nixlore.dev>
In-Reply-To: <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
References: <148175@nixpkgs.nixlore.dev> <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148175#discussion_r789069380
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/abricotine/default.nix b/pkgs/applications/editors/abricotine/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +in stdenv.mkDerivation rec {
> +  pname = "abricotine";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/brrd/abricotine/releases/download/${version}/${pname}-${version}-linux-x64.tar.gz";

The usage of `${pname}` makes it a bit harder to read IMO, with seemingly no benefits. Though this is a bit subjective, feel free to ignore this comment.
```suggestion
    url = "https://github.com/brrd/abricotine/releases/download/${version}/abricotine-${version}-linux-x64.tar.gz";
```
