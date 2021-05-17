From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] organicmaps: init at 2021-05-15
Date: Mon, 17 May 2021 13:14:26 +0000
Message-ID: <123259.rc633518753@nixpkgs.nixlore.dev>
In-Reply-To: <123259.rc633153665@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev> <123259.rc633153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259#discussion_r633518753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  version = "2021-05-15";
> +
> +  src = fetchFromGitHub {
> +    owner = "organicmaps";
> +    repo = "organicmaps";
> +    rev = version;
> +    sha256 = "sha256-g5AV72JZjgcWKTBkve1dAi9W9ocdeWAROy+HCrsILLE=";
> +    fetchSubmodules = true;

> Is there a policy for vendored dependencies?

Not really it but general distro rule is to not do it unless it is necessary.

> There definitely are other packages where we allow it (eg. most of the rust and go based projects).

Those languages are harder or impossible to devendor but c++/cmake projects are usually pretty easy and upstream supports it or we can re-use patches from other distros.

> Of course I could also substitute the bundled sources with the .srcs of the ones we have in nixpkgs but that sounds like a massive hack

That would be better than nothing but we would still double compile libraries most likely. Can we link them to the directories where they are supposed to be maybe?
