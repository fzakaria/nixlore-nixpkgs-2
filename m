From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Fri, 16 Oct 2020 21:09:25 +0000
Message-ID: <100350.rc506722410@nixpkgs.nixlore.dev>
In-Reply-To: <100350.rc503602476@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.rc503602476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r506722410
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

In NixOS, because [r13y](https://r13y.com/), the underlying scripts set some variables for safe dead-ends. Especially, `$HOME` is set to `/homeless-shelter`.

I guess the tests made by the software you are packaging try to write stuff in `$HOME`. Because `/homeless-shelter` is not writable, it fails.

Then, for now just ignore testing phase: `doCheck = false;`

Also, can you please try to set vendorSha256 as null? 

Also, try vendorSha as null and deleteVendor as true too. Just out of curiousity...
