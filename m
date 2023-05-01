From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledgerblue: 0.1.44 -> 0.1.47, fix build
Date: Mon, 01 May 2023 09:39:02 +0000
Message-ID: <229241.rc1181486095@nixpkgs.nixlore.dev>
In-Reply-To: <229241.patch.5d5a1052edc2@nixpkgs.nixlore.dev>
References: <229241@nixpkgs.nixlore.dev> <229241.patch.5d5a1052edc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229241#discussion_r1181486095
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ndeflib/default.nix b/pkgs/development/python-modules/ndeflib/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [
> +    "ndef"
> +  ];
> +
> +  nativeCheckInputs = [ pytest ];
> +
> +  # Two tests in AlternativeCarrierRecord fail, upstream hasn't been updated in a few years
> +  checkPhase = ''

Please do this in `pytestFlagsArray`.
