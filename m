From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ra-multiplex: init at 0.2.2
Date: Wed, 12 Jul 2023 23:11:42 +0000
Message-ID: <239157.rc1261808125@nixpkgs.nixlore.dev>
In-Reply-To: <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
References: <239157@nixpkgs.nixlore.dev> <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239157#discussion_r1261808125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ra-multiplex/default.nix b/pkgs/development/tools/rust/ra-multiplex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoHash = "sha256-MeUtkPjOsL1kQ2W0Q1/OqhKDVXs4cECkATHISpyfp9U=";
> +
> +  src = fetchFromGitHub {
> +    owner = "pr2502";
> +    repo = "ra-multiplex";
> +    rev = "dcb5f83890cb91016b0a1590cc1b732606bb6ec1";
> +    hash = "sha256-Hf4Gj9eXEP4gXiqNV4Jq0oiGLX3DtDF9At1feEZ+bUE=";
> +  };

```suggestion
}:

rustPlatform.buildRustPackage {
  pname = "ra-multiplex";
  version = "0.2.2";

  src = fetchFromGitHub {
    owner = "pr2502";
    repo = "ra-multiplex";
    rev = "dcb5f83890cb91016b0a1590cc1b732606bb6ec1";
    hash = "sha256-Hf4Gj9eXEP4gXiqNV4Jq0oiGLX3DtDF9At1feEZ+bUE=";
  };

  cargoHash = "sha256-MeUtkPjOsL1kQ2W0Q1/OqhKDVXs4cECkATHISpyfp9U=";
```
