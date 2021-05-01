From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sat, 01 May 2021 21:13:05 +0000
Message-ID: <121425.rc624566540@nixpkgs.nixlore.dev>
In-Reply-To: <121425.patch.52985b94e112@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev> <121425.patch.52985b94e112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#discussion_r624566540
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
> @@ -0,0 +1,127 @@
> [...]
> +          HOME=$(pwd) mitmdump \
> +            --listen-port "$proxyPort" \
> +            --ignore-hosts '.*files.pythonhosted.org.*'\
> +            --script ${./filter-pypi-responses.py} &
> +
> +          # wait for proxy to come up
> +          while sleep 0.5; do
> +            timeout 5 curl --proxy http://localhost:$proxyPort http://pypi.org 2>/dev/null && break

Add curl --fail flag? (Maybe it's not strictly needed, but feels like a good idea to me.)
