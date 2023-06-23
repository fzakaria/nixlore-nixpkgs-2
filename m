From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 23 Jun 2023 07:27:46 +0000
Message-ID: <212930.rc1239469661@nixpkgs.nixlore.dev>
In-Reply-To: <212930.rc1239469042@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.rc1239469042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1239469661
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchbittorrent/default.nix b/pkgs/build-support/fetchbittorrent/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    kill $PPID
> +  '';
> +  jsonConfig = (formats.json {}).generate "jsonConfig" config;
> +in
> +runCommand name {
> +  nativeBuildInputs = [ transmission ];
> +  outputHashAlgo = "sha256";
> +  outputHash = sha256;

We use SRI-hashes now, which declare their own algorithm internally.  Raw `sha256` hex strings are only for backward compatibility; since `fetchFromBittorrent` is new, we don't have to support those.
