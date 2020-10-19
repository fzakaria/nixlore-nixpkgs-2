From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Mon, 19 Oct 2020 03:07:49 +0000
Message-ID: <100350.rc507394602@nixpkgs.nixlore.dev>
In-Reply-To: <100350.rc503602476@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.rc503602476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r507394602
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghorg/default.nix b/pkgs/applications/version-management/git-and-tools/ghorg/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "gabrie30";
> +    repo = "ghorg";
> +    rev = "${version}";
> +    sha256 = "0diwndkckv6fga45j9zngizycn5m71r67cziv0zrx6c66ssbj49w";
> +  };
> +

For now, I would push `vendorSha256 = null` and `doCheck = false`.

In this particular case I think the upstream developers need to modify their product. It is not a good practice to use $HOME as placeholder for tests. It could be even flagged as a security flaw.
