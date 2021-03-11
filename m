From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fioctl: init at v0.14.1
Date: Thu, 11 Mar 2021 20:17:54 +0000
Message-ID: <115885.rc592692434@nixpkgs.nixlore.dev>
In-Reply-To: <115885.patch.5c6f1d416f85@nixpkgs.nixlore.dev>
References: <115885@nixpkgs.nixlore.dev> <115885.patch.5c6f1d416f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115885#discussion_r592692434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fioctl/default.nix b/pkgs/tools/admin/fioctl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  vendorSha256 = "1a3x6cv18f0n01f4ac1kprzmby8dphygnwsdl98pmzs3gqqnh284";
> +
> +  runVend = true;
> +
> +  buildFlagsArray = ''
> +    -ldflags=
> +      -X github.com/foundriesio/fioctl/subcommands/version.Commit=${src.rev}

```suggestion
    -ldflags=-s -w -X github.com/foundriesio/fioctl/subcommands/version.Commit=${src.rev}
```
