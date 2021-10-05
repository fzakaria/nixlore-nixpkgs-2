From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Tue, 05 Oct 2021 11:51:48 +0000
Message-ID: <140532.rc722161985@nixpkgs.nixlore.dev>
In-Reply-To: <140532@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#discussion_r722161985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autosuspend/disable-cov.patch b/pkgs/os-specific/linux/autosuspend/disable-cov.patch
> @@ -0,0 +1,19 @@
> [...]
> +@@ -55,8 +55,8 @@
> + filterwarnings =
> +     ignore::DeprecationWarning
> +     default::DeprecationWarning:autosuspend
> +-addopts =
> +-    --cov-config=setup.cfg
> ++#addopts =
> ++#    --cov-config=setup.cfg

Patches are bridle and easily break in the python world. Using
```
substituteInPlace setup.cfg \
  --replace '--cov-config=setup.cfg' ""
```
is more robust and causes less merge conflicts.

Also please don't comment things in patches, just drop them.
