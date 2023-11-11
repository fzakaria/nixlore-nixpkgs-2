From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mne-python: 1.3.1 -> 1.5.1
Date: Sat, 11 Nov 2023 04:51:57 +0000
Message-ID: <258422.rc1390129056@nixpkgs.nixlore.dev>
In-Reply-To: <258422.patch.47df3aea2ceb@nixpkgs.nixlore.dev>
References: <258422@nixpkgs.nixlore.dev> <258422.patch.47df3aea2ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258422#discussion_r1390129056
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
> @@ -1,65 +1,87 @@
> [...]
> -  ];
> +    pytest-harvest
> +  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
>  
>    preCheck = ''
>      export HOME=$TMP
>      export MNE_SKIP_TESTING_DATASET_TESTS=true
>      export MNE_SKIP_NETWORK_TESTS=1

can we possibly also disable some of the slow tests as done in the GitHub actions [here](https://github.com/mne-tools/mne-python/blob/7b3e3c931914ee655486e7b8d5a5a30668ce136f/.github/workflows/tests.yml#L122C50-L122C118)?
