From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Thu, 29 Jun 2023 12:43:01 +0000
Message-ID: <236916.rc1246568763@nixpkgs.nixlore.dev>
In-Reply-To: <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1246568763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub
> +    {
> +      owner = "dagger";
> +      repo = "dagger";
> +      rev = version;

```suggestion
  version = "v0.6.1";
  format = "pyproject";

  disabled = pythonOlder "3.10";

  src = fetchFromGitHub {
    owner = "dagger";
    repo = "dagger";
    rev = "$v${version}";
```
