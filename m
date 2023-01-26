From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: use buildGoModule
Date: Thu, 26 Jan 2023 16:05:51 +0000
Message-ID: <208980.rc1088048301@nixpkgs.nixlore.dev>
In-Reply-To: <208980.patch.645406755545@nixpkgs.nixlore.dev>
References: <208980@nixpkgs.nixlore.dev> <208980.patch.645406755545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208980#discussion_r1088048301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/phylactery/default.nix b/pkgs/servers/web-apps/phylactery/default.nix
> @@ -1,20 +1,24 @@
> [...]
> +    hash = "sha256-HQN6wJ/4YeuQaDcNgdHj0RgYnn2NxXGRfxybmv60EdQ=";
>    };
>  
> -  # Upstream repo doesn't provide any test.
> -  doCheck = false;
> +  vendorHash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +
> +  postPatch = ''

We only forward preBuild to vendoring!?

```suggestion
  preBuild = ''
```
