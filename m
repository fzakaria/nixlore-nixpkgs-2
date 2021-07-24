From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Sat, 24 Jul 2021 19:28:49 +0000
Message-ID: <131258.rc676035860@nixpkgs.nixlore.dev>
In-Reply-To: <131258.patch.621eadcaa61c@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.patch.621eadcaa61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r676035860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigner/default.nix b/pkgs/development/tools/apksigner/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +, makeWrapper
> +, jre
> +, build-tools
> +}:
> +let
> +  tools = builtins.head build-tools;
> +in
> +runCommand "apksigner" { nativeBuildInputs = [ makeWrapper ]; } ''

```suggestion
runCommand "apksigner" {
  nativeBuildInputs = [ makeWrapper ];
} ''
```
