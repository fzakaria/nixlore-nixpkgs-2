From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Thu, 15 Oct 2020 20:16:35 +0000
Message-ID: <100350.rc505812829@nixpkgs.nixlore.dev>
In-Reply-To: <100350.rc503602476@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.rc503602476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r505812829
X-GitHub-Login: vidbina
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

Thanks for pointing out the `vendorSha256` bit, @AndersonTorres. I wasn't even aware of this.

It seems like project authors can choose a [vendoring approach](https://golang.org/ref/mod#vendoring) that works for them. Some go packages in nixpkgs also don't list `vendorSha256` and based on pkgs/development/go-modules/generic/default.nix vendorSha256 is allowed to be null (default) if there already is a vendor directory within the source. Do I have to set `deleteVendor = true` in order to deal with the existence of a vendor directory for this particular project and retrieve the vendored packages during build?

On my setup, I managed to build the ghorg package, and I'm still very much of a noob at times, so some guidance towards a solution would be greatly appreciated.
