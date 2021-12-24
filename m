From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btop: Add darwin support
Date: Fri, 24 Dec 2021 11:41:19 +0000
Message-ID: <151976.rc774988987@nixpkgs.nixlore.dev>
In-Reply-To: <151976.patch.0aaf5768e5f6@nixpkgs.nixlore.dev>
References: <151976@nixpkgs.nixlore.dev> <151976.patch.0aaf5768e5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151976#discussion_r774988987
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -14,14 +17,36 @@ stdenv.mkDerivation rec {
> [...]
> +  ADDFLAGS = with darwin.apple_sdk;
> +    lib.optional stdenv.isDarwin
> +      "-F${frameworks.IOKit}/Library/Frameworks/";
> +
> +  buildInputs = with darwin.apple_sdk;
> +    lib.optionals stdenv.isDarwin [
> +      frameworks.CoreFoundation
> +      frameworks.IOKit

```suggestion
  buildInputs = with darwin.apple_sdk.frameworks;
    lib.optionals stdenv.isDarwin [
      CoreFoundation
      IOKit
```
