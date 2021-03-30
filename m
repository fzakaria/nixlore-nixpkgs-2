From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "pyre: remove"
Date: Tue, 30 Mar 2021 08:00:45 +0000
Message-ID: <118014.rc603870004@nixpkgs.nixlore.dev>
In-Reply-To: <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
References: <118014@nixpkgs.nixlore.dev> <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118014#discussion_r603870004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  };
> +  phases = [ "unpackPhase" "installPhase" ];
> +  installPhase = "cp -r $src $out";
> +};
> +in python3.pkgs.buildPythonApplication {
> +  pname = "pyre-check";
> +  version = pyre-version;
> +  src = pyre-src;

```suggestion
  inherit version src;
```
