From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Thu, 13 Jul 2023 21:00:52 +0000
Message-ID: <243288.rc1263050700@nixpkgs.nixlore.dev>
In-Reply-To: <243288.patch.46f48e86a8b7@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.patch.46f48e86a8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1263050700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar/default.nix b/pkgs/development/python-modules/pulsar/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pname = "pulsar";
> +  inherit src version;
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  preConfigure = ''
> +    cp ${libpulsar-python}/lib/lib_pulsar.so .

Can we symlink this instead?
