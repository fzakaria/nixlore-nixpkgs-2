From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Thu, 17 Jun 2021 14:46:24 +0000
Message-ID: <123318.rc653636513@nixpkgs.nixlore.dev>
In-Reply-To: <123318.rc653589363@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev> <123318.rc653589363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#discussion_r653636513
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch b/pkgs/development/python-modules/requests/0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch
> @@ -0,0 +1,59 @@
> [...]
> +Subject: [PATCH] Prefer NixOS/Nix default CA bundles over certifi
> +
> +Normally, requests gets its default CA bundle from the certifi
> +package.  On NixOS and when using Nix on non-NixOS platforms, we would
> +rather default to using our own certificate bundles controlled by the
> +Nix/NixOS user.
> +
> +This commit overrides certifi's where() function to do the following:

I clarified that sentence as follows:

```
This commit overrides requests.certs.where(), which previously was
just aliased to certifi.where(), so that now it does the following:
```
