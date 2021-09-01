From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Wed, 01 Sep 2021 06:38:55 +0000
Message-ID: <135934.rc699889311@nixpkgs.nixlore.dev>
In-Reply-To: <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r699889311
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "prisma-engines";
> +    rev = version;
> +    sha256 = "sha256-i4r+TRC8454awbqe35Kg3M9xN2NnP8Sbd/dITtm9MDg=";
> +  };
> +
> +  cargoPatches = [
> +    # Remove test from compilation targets:
> +    # they add time to an already long compilation and some fail out-of-the-box.

I'm not saying you should, but if you want, cargo provides ways to skip particular tests.
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/vector/default.nix#L63
You can add it as cargoCheckFlags
(Personally this is good to merge as is. Just mentioning it in case you are interested)
