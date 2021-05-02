From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 08:01:03 +0000
Message-ID: <121425.rc624651321@nixpkgs.nixlore.dev>
In-Reply-To: <121425.rc624566540@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev> <121425.rc624566540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#discussion_r624651321
X-GitHub-Login: DavHau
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

As I understand it, --fail just removes http error messages from the output. But since we have 2>/dev/null, it wouldn't make any difference at all, or would it? Also, the errors we are receiving here are `connection refused` errors which are not affected by this setting anyways.
