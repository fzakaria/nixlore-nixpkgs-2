From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: move nixos test to installCheck
Date: Fri, 29 Oct 2021 15:38:23 +0000
Message-ID: <143375.rc739337925@nixpkgs.nixlore.dev>
In-Reply-To: <143375.patch.4f8999daba5d@nixpkgs.nixlore.dev>
References: <143375@nixpkgs.nixlore.dev> <143375.patch.4f8999daba5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143375#discussion_r739337925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -117,9 +117,11 @@ in stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> -  passthru = {
> -    tests = { inherit (nixosTests) google-cloud-sdk; };
> -  };
> +  doInstallCheck = true;
> +  # Minor smoke test, used to be a NixOS test.

```suggestion
```
We could check the history to get that information and I think it is obvious that the test is minor and does not test a lot.
