From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Thu, 02 Sep 2021 09:43:30 +0000
Message-ID: <135934.rc700924082@nixpkgs.nixlore.dev>
In-Reply-To: <135934.rc699889311@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.rc699889311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r700924082
X-GitHub-Login: pimeys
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

I'd say just disabling the tests is a good thing to do for this build. They are HEAVY. The query engine holds about 15000 tests and now they're all generated on compilation.

We do have an extensive CI setup so I'd say running them again on Nix is probably not needed.
