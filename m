From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 11:14:49 +0000
Message-ID: <102764.rc518685666@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc518665073@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc518665073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r518685666
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  buildInputs = [ pbr ];
> +
> +  propagatedBuildInputs = [
> +    click
> +    colorama
> +    pexpect
> +  ] ++ stdenv.lib.optionals (pythonOlder "3.4") enum34;

I didn't remove this but I fixed `optionals` to `optional`. I don't see any harm in supporting Python 2 as long as it's kept available in nixpkgs.
