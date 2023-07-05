From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urlscan: 0.9.10 -> 1.0.0
Date: Wed, 05 Jul 2023 13:40:13 +0000
Message-ID: <241629.rc1253127188@nixpkgs.nixlore.dev>
In-Reply-To: <241629.patch.67b8982a7af4@nixpkgs.nixlore.dev>
References: <241629@nixpkgs.nixlore.dev> <241629.patch.67b8982a7af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241629#discussion_r1253127188
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/urlscan/default.nix b/pkgs/applications/misc/urlscan/default.nix
> @@ -1,30 +1,43 @@
> [...]
> -  propagatedBuildInputs = [
> -    python3Packages.urwid
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    hatchling
> +    hatch-vcs
> +    setuptools-scm

this is not listed in [pyproject.toml](https://github.com/firecat53/urlscan/blob/0048524efa905d5966a50c9376f4989432135773/pyproject.toml#L2), we can remove it since it is a transitive dependency of `hatch-vcs`
```suggestion
```
