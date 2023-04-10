From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulldown-cmark: init at 0.9.2
Date: Mon, 10 Apr 2023 22:42:06 +0000
Message-ID: <217765.rc1162144661@nixpkgs.nixlore.dev>
In-Reply-To: <217765.patch.9bdc58003708@nixpkgs.nixlore.dev>
References: <217765@nixpkgs.nixlore.dev> <217765.patch.9bdc58003708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217765#discussion_r1162144661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pulldown-cmark/default.nix b/pkgs/tools/typesetting/pulldown-cmark/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-AAb+dSJ1oSRuvWu47VvzCeB6pQE6/+u69io2FsZoZHM=";
> +  };

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "pulldown-cmark";
  version = "0.9.2";

  src = fetchFromGitHub {
    owner = "raphlinus";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-AAb+dSJ1oSRuvWu47VvzCeB6pQE6/+u69io2FsZoZHM=";
  };
```
