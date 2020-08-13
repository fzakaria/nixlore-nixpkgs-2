From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescale-prometheus: init at 0.1.0-beta.1
Date: Thu, 13 Aug 2020 18:00:38 +0000
Message-ID: <95359.rc470145241@nixpkgs.nixlore.dev>
In-Reply-To: <95359.patch.0dbd3c8d0f77@nixpkgs.nixlore.dev>
References: <95359@nixpkgs.nixlore.dev> <95359.patch.0dbd3c8d0f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95359#discussion_r470145241
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/timescale-prometheus/default.nix b/pkgs/servers/monitoring/timescale-prometheus/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "timescale";
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "1q6xky4h9x4j2f0f6ajxwlnqq1pgd2n0z1ldrcifyamd90qkwcm5";
> +  };
> +
> +  vendorSha256 = "sha256:1vp30y59w8mksqxy9ic37vj1jw4lbq24ahhb08a72rysylw94r57";
> +

```suggestion
+ buildFlags = [ "--ldflags" "\"-X main.CommitHash=${version}\"" ];
```

This is not the commit hash, but at least a value.
