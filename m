From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.google-auth: Fix tests after removing pyopenssl
Date: Wed, 06 Jul 2022 13:54:50 +0000
Message-ID: <180301.rc914870000@nixpkgs.nixlore.dev>
In-Reply-To: <180301.patch.75d5aba6a579@nixpkgs.nixlore.dev>
References: <180301@nixpkgs.nixlore.dev> <180301.patch.75d5aba6a579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180301#discussion_r914870000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -46,21 +48,11 @@ buildPythonPackage rec {
> [...]
> -    # For more information, see https://cffi.readthedocs.io/en/latest/using.html#callbacks
> -    "test_configure_mtls_channel_with_callback"
> -    "test_configure_mtls_channel_with_metadata"
> -    "TestDecryptPrivateKey"
> -    "TestMakeMutualTlsHttp"
> -    "TestMutualTlsAdapter"
> +  # Disable tests related to pyopenssl
> +  disabledTestPaths = [

```suggestion
  disabledTestPaths = [
    # Disable tests related to pyopenssl
```
