From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaggle: init at 1.5.6
Date: Sat, 04 Jul 2020 18:50:40 +0000
Message-ID: <92147.rc449796645@nixpkgs.nixlore.dev>
In-Reply-To: <92147.rc449794093@nixpkgs.nixlore.dev>
References: <92147@nixpkgs.nixlore.dev> <92147.rc449794093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92147#discussion_r449796645
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # Tests try to access the network.
> +  checkPhase = ''
> +    export HOME="$TMP"
> +    mkdir -p "$HOME/.kaggle/"
> +    echo '{"username":"foobar","key":"00000000000000000000000000000000"}' > "$HOME/.kaggle/kaggle.json"
> +    $out/bin/kaggle --help > /dev/null
> +  '';
> +  pythonImportsCheck = [ "kaggle" ];

I think the warning if fine, the `$out/bin/kaggle --help` still returns 0, even with the warnings.

My main concern is just that a dependency bump map break it, and we won't know about it until runtime (after someone does an update and the package then fails)
