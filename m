From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Tue, 23 Mar 2021 02:50:04 +0000
Message-ID: <116570.rc599221771@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc598025240@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc598025240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r599221771
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum_py/default.nix b/pkgs/development/python-modules/plum_py/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    python = "py3";
> +    sha256 = "0jagksgwfya0wa978yf24mdv4qrlklj7vld4qpi5a8n589jnrm9k";
> +  };
> +
> +  checkInputs = [ pytest ];

For some reason I don't understand, running `pytest` in this repo fails, while running `pytest tests` finds all the tests and succeeds. This makes `pytestCheckHook` fail also, but the explicit command works.

They have a `tox.ini` that has the command (essentially, minus some coverage stuff) `pytest tests`, so that's definitely what's expected.
