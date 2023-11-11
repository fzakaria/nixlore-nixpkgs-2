From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mne-python: 1.3.1 -> 1.5.1
Date: Sat, 11 Nov 2023 04:45:51 +0000
Message-ID: <258422.rc1390128077@nixpkgs.nixlore.dev>
In-Reply-To: <258422.patch.47df3aea2ceb@nixpkgs.nixlore.dev>
References: <258422@nixpkgs.nixlore.dev> <258422.patch.47df3aea2ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258422#discussion_r1390128077
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
> @@ -1,65 +1,87 @@
> [...]
> -    scikit-learn
>      pytest-timeout
> -  ];
> +    pytest-harvest
> +  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
>  
>    preCheck = ''
>      export HOME=$TMP

maybe `export HOME=$(mktemp -d)`
