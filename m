From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcp: init at 0.2.0
Date: Thu, 08 Jul 2021 23:08:36 +0000
Message-ID: <129692.rc666570954@nixpkgs.nixlore.dev>
In-Reply-To: <129692.patch.680a52bf76d3@nixpkgs.nixlore.dev>
References: <129692@nixpkgs.nixlore.dev> <129692.patch.680a52bf76d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129692#discussion_r666570954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fcp/default.nix b/pkgs/tools/misc/fcp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoSha256 = "1arrw4fz3f3wfjy9nb8vm707vhh4x0vv9wv8z2s07b4qcwwih8k4";
> +
> +  nativeBuildInputs = [ expect ];
> +
> +  # character_device fails with "File name too long" on darwin
> +  doCheck = !stdenv.isDarwin;
> +
> +  preConfigure = ''

```suggestion
  postPatch = ''
```
