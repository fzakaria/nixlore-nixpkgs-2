From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Mon, 08 May 2023 17:11:42 +0000
Message-ID: <220057.rc1187683880@nixpkgs.nixlore.dev>
In-Reply-To: <220057.rc1185448701@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev> <220057.rc1185448701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#discussion_r1187683880
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.0.28";
> +
> +  src = fetchFromGitHub {
> +    owner = "foxglove";
> +    repo = "mcap";
> +    rev = "fd3ecada218f41929c6d430acba3561e5ebfaf08";
> +    sha256 = "sha256-pIZThgb0wRmhNi3YrYTC+Tr6a/4Q7CWuHw+icjb1p8g=";
> +  } + "/go/cli/mcap";

When I use `sourceRoot = "source/go/cli/mcap"` I get the following error when `buildGoModule` runs `go vendor`: 
```
go: -mod may only be set to readonly when in workspace mode, but it i>
        Remove the -mod flag to use the default readonly value,
        or set GOWORK=off to disable workspace mode.
```
