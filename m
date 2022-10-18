From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: init at 3.2.0
Date: Tue, 18 Oct 2022 17:32:45 +0000
Message-ID: <193038.rc998524782@nixpkgs.nixlore.dev>
In-Reply-To: <193038.rc998516387@nixpkgs.nixlore.dev>
References: <193038@nixpkgs.nixlore.dev> <193038.rc998516387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193038#discussion_r998524782
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tomlplusplus";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "marzer";
> +    repo = pname;
> +    rev = "4b166b69f28e70a416a1a04a98f365d2aeb90de8";

If the tag gets replaced the build will fail, there's a sha hash below.

By convention tags are usually used in nixpkgs, makes it easier to verify the commit's the right one. You can set a commit that's in a fork or a PR for github repos and it'll still fetch, so it's a potential vector for someone to sneak something in. I checked the tag and commit match here though.
