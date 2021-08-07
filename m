From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-testing: init at 3.4.0
Date: Sat, 07 Aug 2021 10:09:49 +0000
Message-ID: <132904.rc684614163@nixpkgs.nixlore.dev>
In-Reply-To: <132904.r724809464@nixpkgs.nixlore.dev>
References: <132904@nixpkgs.nixlore.dev> <132904.r724809464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132904#discussion_r684614163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/chart-testing.nix b/pkgs/applications/networking/cluster/helm/chart-testing.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildGoModule rec {
> +  pname = "chart-testing";
> +  version = "v3.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "helm";
> +    repo = pname;
> +    rev = version;

```suggestion
  version = "3.4.0";

  src = fetchFromGitHub {
    owner = "helm";
    repo = pname;
    rev = "v${version}";
```
