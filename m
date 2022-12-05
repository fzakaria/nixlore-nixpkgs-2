From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Mon, 05 Dec 2022 20:52:22 +0000
Message-ID: <193216.rc1040083652@nixpkgs.nixlore.dev>
In-Reply-To: <193216.patch.7f114675cc89@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.patch.7f114675cc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040083652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuild ? false
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nimbus";
> +  version = "22.11.0";
> +  commit = "356dd4ee";
> +  name = "${pname}-${version}-${commit}";

```suggestion
```

name should generally be pname+"-"+version. Also we do not need a git short sha, it is usually not worth the extra effort to make it compatible with udpate scripts.
