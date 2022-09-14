From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.consul2: init at 0.1.5
Date: Wed, 14 Sep 2022 12:06:29 +0000
Message-ID: <191068.rc970719420@nixpkgs.nixlore.dev>
In-Reply-To: <191068.rc970132298@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev> <191068.rc970132298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068#discussion_r970719420
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/consul2/default.nix b/pkgs/development/python-modules/consul2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-KchZ3nPhfzarmb6DH9wdkk8W6HciMyd6KO+St7mZlc0=";
> +  };
> +
> +  buildInputs = [ requests six pytest ];
> +
> +  # No tests distributed. https://github.com/cablehead/python-consul/issues/133

Looks like some tests actually require Consul binaries to be included:
```
>     raise child_exception_type(errno_num, err_msg, err_filename)
E     FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tests/consul.linux64'
```
I think I'll just disable them.
