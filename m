From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Tue, 24 Oct 2023 00:42:53 +0000
Message-ID: <157161.rc1369427160@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc1369010401@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc1369010401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r1369427160
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -41,4 +42,8 @@ python3Packages.buildPythonApplication {
>      echo -e "\x1b[32m## run black\x1b[0m"
>      black --check --diff .
>    '';
> +
> +  passthru.tests = {
> +    inherit (nixosTests.nixos-test-driver) driver;

All of them := all of the driver.*
All of them := nixosTests.nixos-test.driver.* ?

Either case, more tests is always good in my book and the test driver has suffered from several backlashes in the past due to excessively (good I guess) type checking and formatting.

If you suggest me to add all of them, will do so.
