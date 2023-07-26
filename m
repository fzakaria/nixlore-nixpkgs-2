From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Wed, 26 Jul 2023 12:43:48 +0000
Message-ID: <207766.rc1274902404@nixpkgs.nixlore.dev>
In-Reply-To: <207766.rc1274887765@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev> <207766.rc1274887765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#discussion_r1274902404
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
> @@ -0,0 +1,227 @@
> [...]
> +
> +depot_tools_checkout = tempfile.TemporaryDirectory()
> +subprocess.check_call([
> +    "nix-prefetch-git",
> +    "--builder", "--quiet",
> +    "--url", "https://chromium.googlesource.com/chromium/tools/depot_tools",
> +    "--out", depot_tools_checkout.name,
> +    "--rev", "543fdf32d15fe47a0beadc3f5a3e0d6218ad237c"])

Yes, it is a known working rev. But should be independent of the chromium version.
