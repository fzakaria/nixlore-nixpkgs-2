From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310.pkgs.ucsmsdk: init at 0.9.14
Date: Sun, 23 Jul 2023 21:37:06 +0000
Message-ID: <237570.rc1271561039@nixpkgs.nixlore.dev>
In-Reply-To: <237570.patch.eb04b6a36ed3@nixpkgs.nixlore.dev>
References: <237570@nixpkgs.nixlore.dev> <237570.patch.eb04b6a36ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237570#discussion_r1271561039
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ucsmsdk/default.nix b/pkgs/development/python-modules/ucsmsdk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "ucsmsdk";
> +    rev = "v${version}";
> +    sha256 = "sha256-lSkURvKRgW+qV1A8OT4WYsMGlxxIqaFnxQ3Rnlixdw0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pyparsing
> +    setuptools

Even though it's listed in `requirements.txt`, I don't think this is a necessary propagated dependency. Maybe we can remove it using `pythonRelaxDepsHook`.
