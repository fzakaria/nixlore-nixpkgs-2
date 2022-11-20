From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sun, 20 Nov 2022 06:11:11 +0000
Message-ID: <201798.rc1027231697@nixpkgs.nixlore.dev>
In-Reply-To: <201798.patch.aa26df57387e@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.patch.aa26df57387e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1027231697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +  SAPLING_VERSION = version;
> +  # FIXME: python -c 'import struct, hashlib; str(struct.unpack(">Q", hashlib.sha1("< SAPLING_VERSION >".encode("ascii")).digest()[:8])[0])'
> +  SAPLING_VERSION_HASH = "5535144625961033752";
> +
> +  doCheck = false;
> +
> +  nativeBuildInputs = [
> +    sd

Using some standard tools like sed seems to be not possible for hip upstreams. Sigh...
