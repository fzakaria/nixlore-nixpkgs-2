From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Sat, 17 Oct 2020 02:15:47 +0000
Message-ID: <100350.rc506782460@nixpkgs.nixlore.dev>
In-Reply-To: <100350.rc503602476@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.rc503602476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r506782460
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

So... `vendorSha256 = null` and `doCheck = false` builds :+1:

I did however find a way to run the tests by setting `$HOME` to the `$TMPDIR` (i.e.: `/build`) directory. Is this a bad practice? I figured that this may pass the smell test as the change to `$TMPDIR` is deterministic since it's just a copy from a file already in the source to a "legal" path.

I thought this would be better in case the project adds some decent tests down the line :wink:.

If you decide that this reeks, I'll just push the `vendorSha256 = null` and `doCheck = false` bit such that we can move this along. Thanks for your input, we're almost there. :smile:
