From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Thu, 11 Mar 2021 11:36:31 +0000
Message-ID: <115121.rc592287619@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc589734807@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc589734807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r592287619
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/harvid/default.nix b/pkgs/tools/video/harvid/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "0l1plfsfh2ixhlzg3hqqvjj42z7g422718a9kgbh7b4p882n71x7";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ ffmpeg libjpeg libpng ];
> +
> +  makeFlags = [ "DESTDIR=$(out)" ''libdir="/lib"'' ];

> Yet another reason to use nixpkgs-fmt.

After a week, this is the first comment where you've mentioned `nixpkgs-fmt` in review of this PR at all. I did not realise the tool even existed until yesterday.

I personally do not care which tool is used at all - just as long as there is some standard one so that I do not have to guess which maintainer I'm going to get and decipher their personal styling preferences by trawling through the recent PRs they've landed.

> nixpkgs-fmt does not enforce such formatting changes but it will also not revert the current way.

I highly recommend that if you have no direct reference in the standard documentation or standard automated tool that users have access to, that you be more lenient in PRs on these finer styling nits. Otherwise, if it means enough to you, I recommend updating the necessary tools, contributing docs and/or manual accordingly.
