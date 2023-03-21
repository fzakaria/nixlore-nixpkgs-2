From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bqn386: init at unstable-2022-05-16
Date: Tue, 21 Mar 2023 00:40:49 +0000
Message-ID: <222075.rc1142800384@nixpkgs.nixlore.dev>
In-Reply-To: <222075.rc1141546969@nixpkgs.nixlore.dev>
References: <222075@nixpkgs.nixlore.dev> <222075.rc1141546969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222075#discussion_r1142800384
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/bqn386/default.nix b/pkgs/data/fonts/bqn386/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "BQN386";
> +  version = "unstable-2022-05-16";
> +
> +  src = fetchFromGitHub {
> +    owner = "dzaima";
> +    repo = pname;

This is not recommended, because

1. there is few to no reason to parameterize attributes that never change
2. `pname` should be all lowercase (the only exception I can remember is SDL, for historic reasons)
3. by the point above, sometimes it is harder to convert one parameter to the other.
