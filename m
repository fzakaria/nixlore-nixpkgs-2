From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.consul2: init at 0.1.5
Date: Wed, 14 Sep 2022 12:03:42 +0000
Message-ID: <191068.rc970716770@nixpkgs.nixlore.dev>
In-Reply-To: <191068.rc970132298@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev> <191068.rc970132298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068#discussion_r970716770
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

Indeed, using `fetchFromGitHub` does include tests. But I am having trouble making them work, despite adding `twisted` to `checkInputs` list:
```
       > WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff5945de0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/pytest-twisted/
       > ERROR: Could not find a version that satisfies the requirement pytest-twisted (from versions: none)
       > ERROR: No matching distribution found for pytest-twisted
```
