From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sq: init at 0.15.4
Date: Sun, 03 Apr 2022 10:06:46 +0000
Message-ID: <162835.rc841198170@nixpkgs.nixlore.dev>
In-Reply-To: <162835.rc841121942@nixpkgs.nixlore.dev>
References: <162835@nixpkgs.nixlore.dev> <162835.rc841121942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162835#discussion_r841198170
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sq/default.nix b/pkgs/development/tools/sq/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  vendorSha256 = "sha256-lNpWXKtnzwySzinNPxAKuaLqweWuS6zz8s2W4xXWlqM=";
> +
> +  # Some tests violates sandbox constraints.
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-s" "-w" "-X github.com/neilotoole/sq/cli/buildinfo.Version=${version}"

Because It is set in [cli/buildinfo/buildinfo.go](https://github.com/neilotoole/sq/blob/957772902a7618e0d84848a4069670948f7f0746/cli/buildinfo/buildinfo.go#L9-L11).
