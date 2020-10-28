From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.google_auth: 1.20.1 -> 1.22.1
Date: Wed, 28 Oct 2020 21:40:07 +0000
Message-ID: <101029.rc513778047@nixpkgs.nixlore.dev>
In-Reply-To: <101029.rc513763803@nixpkgs.nixlore.dev>
References: <101029@nixpkgs.nixlore.dev> <101029.rc513763803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101029#discussion_r513778047
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google_cloud_bigquery/default.nix b/pkgs/development/python-modules/google_cloud_bigquery/default.nix
> @@ -1,30 +1,29 @@
> [...]
> +    proto-plus
> +    pyarrow
> +  ];
> +
> +  # prevent google directory from shadowing google imports
>    # call_api_applying_custom_retry_on_timeout requires credentials
>    # test_magics requires modifying sys.path
>    checkPhase = ''

Strange, all tests pass on my machine. Just checked again with `nix-build -A python38Packages.google_cloud_bigquery`. I can disable the test, though.
