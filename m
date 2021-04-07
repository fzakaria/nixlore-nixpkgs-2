From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-cash: 4.2.0 -> 4.2.4 and fix build
Date: Wed, 07 Apr 2021 15:03:24 +0000
Message-ID: <118723.rc608739371@nixpkgs.nixlore.dev>
In-Reply-To: <118723.rc608676159@nixpkgs.nixlore.dev>
References: <118723@nixpkgs.nixlore.dev> <118723.rc608676159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118723#discussion_r608739371
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pathvalidate/default.nix b/pkgs/development/python-modules/pathvalidate/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-PJvZTH7CPpz7IR/741audfl51sCZosdF7pSQ9STzJGg=";
> +  };
> +
> +  disabled = pythonOlder "3.5";
> +
> +  # Tests require pytest-discord and pytest-md-report.

`pytest-md-report` is actually depends on `pathvalidate` itself, making a cycle. They also have some dependencies missing. I'm not sure they are worth packaging for a test.
