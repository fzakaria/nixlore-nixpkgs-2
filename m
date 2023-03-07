From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blobfile: init at 2.0.1
Date: Tue, 07 Mar 2023 20:28:45 +0000
Message-ID: <219647.rc1128548134@nixpkgs.nixlore.dev>
In-Reply-To: <219647.patch.7e4ddf69e2f7@nixpkgs.nixlore.dev>
References: <219647@nixpkgs.nixlore.dev> <219647.patch.7e4ddf69e2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219647#discussion_r1128548134
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blobfile/default.nix b/pkgs/development/python-modules/blobfile/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    urllib3
> +    pycryptodomex
> +    lxml
> +    filelock
> +  ];
> +
> +
> +  doCheck = false;

Please add a comment explaining why checks have to be disabled

I took a quick look and it seems like the pytest stuff in the package expects to have internet access and the stuff in the `testing` directory aren't otherwise that useful since they just call (optionally) docker, a (optional) formatter, a type checker, and then pytest. If you had other reasons though please add them
