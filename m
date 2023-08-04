From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdiskusage: init at 1.60
Date: Fri, 04 Aug 2023 19:15:33 +0000
Message-ID: <246950.rc1284763807@nixpkgs.nixlore.dev>
In-Reply-To: <246950.patch.8c0f46ab8556@nixpkgs.nixlore.dev>
References: <246950@nixpkgs.nixlore.dev> <246950.patch.8c0f46ab8556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246950#discussion_r1284763807
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xdiskusage/default.nix b/pkgs/tools/misc/xdiskusage/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "xdiskusage";
> +  version = "1.60";
> +
> +  src = fetchurl {
> +    urls = [
> +      "https://xdiskusage.sourceforge.net/${pname}-${version}.tgz"

Do not parameterize `pname`:

```suggestion
      "https://xdiskusage.sourceforge.net/xdiskusag -${version}.tgz"
```
