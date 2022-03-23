From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flywheel-cli: init at 16.2.0
Date: Wed, 23 Mar 2022 15:44:11 +0000
Message-ID: <165458.rc833424836@nixpkgs.nixlore.dev>
In-Reply-To: <165458.patch.603e9d7b6483@nixpkgs.nixlore.dev>
References: <165458@nixpkgs.nixlore.dev> <165458.patch.603e9d7b6483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165458#discussion_r833424836
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/flywheel-cli/default.nix b/pkgs/applications/science/biology/flywheel-cli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    x86_64-darwin = "sha256-OIyEu3Hsobui9s5+T9nC10SxMw0MhgmTA4SN9Ridyzo=";
> +    x86_64-linux = "sha256-SxBjRd95hoh2zwX6IDnkZnTWVduQafPHvnWw8qTuM78=";
> +  }.${system} or throwSystem;
> +
> +  src = fetchurl {
> +    url = "https://storage.googleapis.com/flywheel-dist/cli/${version}/fw-${os}_amd64-${version}.zip";
> +    inherit sha256;
> +  };

I tried to compile the Flywheel CLI from scratch, utilizing the `Makefile` included with the project. I ran into a bunch of issues (e.g., the project depends on an EOL version of Go, it's a Go + Python project), spent a day trying to get things to work, and decided to take the path of least resistance by using `fetchurl` on their prebuilt binary.

The consequence is we're limited to `x86_64-darwin` and `x86-64-linux`.
