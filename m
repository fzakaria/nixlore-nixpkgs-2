From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Sat, 15 Jul 2023 12:25:44 +0000
Message-ID: <243459.rc1264400186@nixpkgs.nixlore.dev>
In-Reply-To: <243459.rc1264045963@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.rc1264045963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264400186
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-hayfdcYAgIopfUiAR/AUWMuTzwpXvXuq6iPp9uhWN1M=";
> +  };
> +
> +  # Not using pythonRelaxDepsHook here, because it is not sufficient to make pytest happy

> and no postPatch works fine for me. No need to disable tests.

can confirm. thank you for figuring this out. I have no idea how I arrived at the assumption that pythonRelaxDepsHook does not work 😅
