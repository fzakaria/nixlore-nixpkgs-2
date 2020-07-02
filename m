From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpromhttp: init at 0.1.1, build in combination with libprom
Date: Thu, 02 Jul 2020 03:13:54 +0000
Message-ID: <91908.rc448724441@nixpkgs.nixlore.dev>
In-Reply-To: <91908.patch.dcfd6141c119@nixpkgs.nixlore.dev>
References: <91908@nixpkgs.nixlore.dev> <91908.patch.dcfd6141c119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91908#discussion_r448724441
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/prometheus-client-c/default.nix b/pkgs/development/libraries/prometheus-client-c/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        repo = "prometheus-client-c";
> +        rev = "v${version}";
> +        sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";
> +      };
> +
> +      nativeBuildInputs = [ cmake ];
> +      inherit buildInputs;
> +      doCheck = false;

I don't think this is necessary. I imagine this is because it doesn't currently have tests -- if this changes in the future, we will want to run their tests without allowing the possibility of forgetting to remove this line at that point.

I removed this locally and both libraries built fine, so I'd prefer this removed (unless a strong case can be made otherwise).

```suggestion
```
