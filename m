From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivpn{,-service}: 3.10.0 -> 3.10.15, init ivpn module
Date: Tue, 18 Apr 2023 15:09:19 +0000
Message-ID: <226514.rc1170184925@nixpkgs.nixlore.dev>
In-Reply-To: <226514@nixpkgs.nixlore.dev>
References: <226514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226514#discussion_r1170184925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn/binary-paths.patch b/pkgs/tools/networking/ivpn/binary-paths.patch
> @@ -0,0 +1,125 @@
> [...]
> ++	}
> +
> +-	dnscryptproxyBinPath = path.Join(installDir, "dnscrypt-proxy/dnscrypt-proxy")
> ++	if p, err := exec.LookPath("dnscrypt-proxy"); err == nil {
> ++		if p, err = filepath.Abs(p); err == nil {
> ++			dnscryptproxyBinPath = p
> ++		}
> ++	}

We could just hardcode those paths into the code with nix and drop the error checking
