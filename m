From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stanza: init 1.3.0
Date: Sun, 31 Oct 2021 21:46:41 +0000
Message-ID: <143679.rc739880486@nixpkgs.nixlore.dev>
In-Reply-To: <143679.rc739362454@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev> <143679.rc739362454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679#discussion_r739880486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    protobuf
> +    requests
> +    six
> +    pytorch
> +    tqdm
> +  ];
> +
> +  doCheck = false;

The tests try to connect to the internet which is forbidden in the sandbox. Either disable the tests that do that or disable them entirely. Either way this needs that information as a comment and a pythonImportsChecks.
