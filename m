From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Thu, 17 Aug 2023 00:40:34 +0000
Message-ID: <238429.rc1296562119@nixpkgs.nixlore.dev>
In-Reply-To: <238429.rc1288591690@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.rc1288591690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1296562119
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  name = pname;
> +  inherit pname;
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "${homepage}/releases/download/v${version}/${filename}";
> +    inherit sha256;

`hash` does not accept this blank type.
```suggestion
    hash = "<convert to sri>";
```
Run `nix hash to-sri sha256:0abc03c5a8cf9557309d054d2281b4267951f5d929c8ee11d4f015ed335ef2f2`
