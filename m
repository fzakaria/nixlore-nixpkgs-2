From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 22:23:38 +0000
Message-ID: <119719.rc619717137@nixpkgs.nixlore.dev>
In-Reply-To: <119719.r644070811@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.r644070811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619717137
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/oniguruma.nix b/pkgs/servers/seafile-server/oniguruma.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "oniguruma";
> +  version = "unstable-2021-04-23";
> +
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "libevhtp";
> +    rev = "18c649203f009ef1d77d6f8301eba09af3777adf";

While the official (but outdated) instructions of the Seafile team still recommend building against this ancient libevhtp version, I'd advice you not to do so. old versions [had an oniguruma bundled with known CVEs](https://github.com/criticalstack/libevhtp/issues/60).
Thus I even understand less why you're fetching libevhtp just for getting oniguruma? Unless I am misunderstanding something, I'd consider this a blocker.

seafile-server can be built against recent libevhtp releases, but needs some patches to do so. I have maintained a patch set that works against current releases https://git.orlives.de/schmittlauch/nixos-seafile-overlay/src/branch/mainline/seafile-server/recent_libevhtp.patch , see also my derivation https://git.orlives.de/schmittlauch/nixos-seafile-overlay/src/branch/mainline/seafile-server/default.nix#L65
