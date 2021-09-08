From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Wed, 08 Sep 2021 00:15:14 +0000
Message-ID: <133901.rc703933367@nixpkgs.nixlore.dev>
In-Reply-To: <133901.patch.a4478b6109c8@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.patch.a4478b6109c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r703933367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gocd-agent/default.nix b/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
> @@ -19,8 +19,13 @@ stdenv.mkDerivation rec {
> [...]
> +  buildCommand =
> +    let
> +      versionParts = lib.splitString "-" version;
> +      baseVersion = lib.lists.elemAt versionParts 0;
> +    in
> +    ''
> +      unzip $src -d $out
> +      mv $out/go-agent-${baseVersion} $out/go-agent

Can we use a wildcard ``*`` instead? It could simplify this section by a lot.
