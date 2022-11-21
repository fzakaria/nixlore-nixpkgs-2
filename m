From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Mon, 21 Nov 2022 19:49:18 +0000
Message-ID: <198825.rc1028458239@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027039061@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027039061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1028458239
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/austin-python/default.nix b/pkgs/development/python-modules/austin-python/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    toml
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  doCheck = austin != null;

I don't see how this is supposed to work:

- austin requires austin-python for its checkPhase
- austin-python needs to be patched to point to austin for it to be freestanding in nixpkgs

If you just make austin depend on austin-python minus its own tests, there's still a circular dependency because of the reference in postPatch.
