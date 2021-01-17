From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-corporal: init at 2.0.1
Date: Sun, 17 Jan 2021 19:12:12 +0000
Message-ID: <99074.rc559224983@nixpkgs.nixlore.dev>
In-Reply-To: <99074.patch.08f9638caa00@nixpkgs.nixlore.dev>
References: <99074@nixpkgs.nixlore.dev> <99074.patch.08f9638caa00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99074#discussion_r559224983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-corporal/default.nix b/pkgs/servers/matrix-corporal/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "devture";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0xmfdqvyl956s2y0qa7mcbkbcdzpicjxxxaz181gwdin8h9mdj0p";
> +  };
> +
> +  buildFlagsArray = [
> +    "-ldflags=-X main.GitCommit=${version} -X main.GitBranch=${version} -X main.GitState=nixpkgs -X main.GitSummary=${version} -X main.Version=${version}"

```suggestion
    "-ldflags=-s -w -X main.GitCommit=${version} -X main.GitBranch=${version} -X main.GitState=nixpkgs -X main.GitSummary=${version} -X main.Version=${version}"
```
