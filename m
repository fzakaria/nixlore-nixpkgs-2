From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] truvari: 1.3.4 -> 2.0.2, add new dependencies & fix build
Date: Tue, 22 Sep 2020 18:22:22 +0000
Message-ID: <98283.rc492943550@nixpkgs.nixlore.dev>
In-Reply-To: <98283.rc492495984@nixpkgs.nixlore.dev>
References: <98283@nixpkgs.nixlore.dev> <98283.rc492495984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98283#discussion_r492943550
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytabix/default.nix b/pkgs/development/python-modules/pytabix/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [ zlib ];
> +
> +  doCheck = !isPy3k;
> +  preCheck = ''
> +    substituteInPlace test/test.py \
> +      --replace 'test_remote_file' 'dont_test_remote_file'
> +  '';

That's .. strange. What was the failure? An earlier version of this PR didn't disable the tests on py27, but this version builds for me on macos 10.14 & linux under nixpkgs-review.
