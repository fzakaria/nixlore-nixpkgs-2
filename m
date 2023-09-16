From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netclient: init at 0.21.0
Date: Sat, 16 Sep 2023 19:42:21 +0000
Message-ID: <244197.rc1328001782@nixpkgs.nixlore.dev>
In-Reply-To: <244197@nixpkgs.nixlore.dev>
References: <244197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244197#discussion_r1328001782
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netclient/default.nix b/pkgs/applications/networking/netclient/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "netclient";
> +    rev = "v${version}";
> +    hash = "sha256-68/BmVoAFaIg4vgjzhedSBqm6H9VDu3M7JemfPEcpjQ=";
> +  };
> +
> +  vendorHash = "sha256-CsW4tW6+INw93A7uXtHeVnxRrE5unHXhm2SOmQkJwYA=";
> +
> +  buildInputs = [ ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa

```suggestion
  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa
```
