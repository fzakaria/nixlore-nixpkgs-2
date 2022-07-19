From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Tue, 19 Jul 2022 00:49:46 +0000
Message-ID: <181963.rc923967639@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923959409@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923959409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923967639
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  name = "ble.sh";
> +  version = "0.3.3";
> +
> +  nativeBuildInputs = [ git ];
> +
> +  src = fetchgit {
> +    url = "https://github.com/akinomyoga/ble.sh.git";
> +    rev = "refs/tags/v0.3.3";

v0.3.3 does not need it, but latest unstable ble.sh needs .git directory. For this reason, on the upcoming new version `fetchgit`'s `leaveDotGit` will be needed.
I'll add `leaveDotGit` on this version of derivation too.
