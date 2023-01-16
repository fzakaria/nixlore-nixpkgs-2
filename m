From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Mon, 16 Jan 2023 08:04:50 +0000
Message-ID: <210866.rc1070933226@nixpkgs.nixlore.dev>
In-Reply-To: <210866.patch.c98d09461e37@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.patch.c98d09461e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1070933226
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://software.kimmo.suominen.com/${pname}-${version}.tar.gz";
> +    sha256 = "039a140fa11cf153cc4d03e4f753b7ff142cab88ff116b7600ccf9edee81927c";
> +  };
> +
> +  makeFlags = [
> +    "TOOLPATH=${coreutils}/bin:${gnused}/bin:${less}/bin"

```suggestion
    "TOOLPATH=${lib.makeBinPath [ coreutils gnused less ]}"
```
