From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 13:29:17 +0000
Message-ID: <121425.rc624695428@nixpkgs.nixlore.dev>
In-Reply-To: <121425.patch.52985b94e112@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev> <121425.patch.52985b94e112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#discussion_r624695428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
> @@ -0,0 +1,181 @@
> [...]
> +          HOME=$(pwd) mitmdump \
> +            --listen-port "$proxyPort" \
> +            --ignore-hosts '.*files.pythonhosted.org.*'\
> +            --script ${./filter-pypi-responses.py} &
> +
> +          # wait for proxy to come up
> +          while sleep 0.5; do
> +            timeout 5 curl --fail --proxy http://localhost:$proxyPort http://pypi.org 2>/dev/null && break

```suggestion
            timeout 5 curl -fLsS --proxy http://localhost:$proxyPort http://pypi.org && break
```

Just a suggestion:

I use those args in many scripts and they are a good mixture between being silent, compatible and still showing important errors. Feel free to adapt.

-f -> --fail
-L -> follow redirects
-s -> silen
-S -> show errors in silent
