From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sq: init at 0.15.4
Date: Sat, 02 Apr 2022 21:36:04 +0000
Message-ID: <162835.rc841121942@nixpkgs.nixlore.dev>
In-Reply-To: <162835.patch.9f19ba380e63@nixpkgs.nixlore.dev>
References: <162835@nixpkgs.nixlore.dev> <162835.patch.9f19ba380e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162835#discussion_r841121942
X-GitHub-Login: auroraanna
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

The nixpkgs manual says that the `-X` option is to make the executable aware of it's own version. But then why is the `github...` stuff needed?
