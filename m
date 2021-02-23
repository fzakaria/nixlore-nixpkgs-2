From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tpm2-pytss: init at 0.2.4
Date: Tue, 23 Feb 2021 08:13:44 +0000
Message-ID: <114080.rc580836923@nixpkgs.nixlore.dev>
In-Reply-To: <114080.patch.eea5575bd364@nixpkgs.nixlore.dev>
References: <114080@nixpkgs.nixlore.dev> <114080.patch.eea5575bd364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114080#discussion_r580836923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -27,14 +27,40 @@ stdenv.mkDerivation rec {
> [...]
> +      ', "libtss2' \
> +      ", \"$out/lib/libtss2"
> +    substituteInPlace ./test/unit/tctildr-dl.c --replace \
> +      ', "foo' \
> +      ", \"$out/lib/foo"
> +    substituteInPlace ./test/unit/tctildr-dl.c --replace \
> +      ', TEST_TCTI_NAME' \
> +      ", \"$out/lib/\"TEST_TCTI_NAME"

```suggestion
    substituteInPlace src/tss2-tcti/tctildr-dl.c \
      --replace '@PREFIX@' $out/lib/
    substituteInPlace ./test/unit/tctildr-dl.c \
      --replace ', "libtss2' ", \"$out/lib/libtss2"
      --replace ', "foo' ", \"$out/lib/foo" \
      --replace ', TEST_TCTI_NAME' ", \"$out/lib/\"TEST_TCTI_NAME"
```
