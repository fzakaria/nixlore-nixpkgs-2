From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Tue, 29 Nov 2022 16:42:04 +0000
Message-ID: <203417.rc1034997842@nixpkgs.nixlore.dev>
In-Reply-To: <203417@nixpkgs.nixlore.dev>
References: <203417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417#discussion_r1034997842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10953,7 +10953,13 @@ self: super: with self; {
> [...]
> -  tensorflow-build = callPackage ../development/python-modules/tensorflow {
> +  tensorflow-build =
> +    # x86_64-darwin: tensorflow does not build on default 10.12 sdk
> +    let call = if stdenv.hostPlatform.system == "x86_64-darwin"
> +        then pkgs.darwin.apple_sdk_11_0.callPackage
> +        else callPackage;
> +    in
> +    call ../development/python-modules/tensorflow {

```suggestion
  # x86_64-darwin: tensorflow does not build on default 10.12 sdk
  tensorflow-build = darwin.apple_sdk_11_0.callPackage ../development/python-modules/tensorflow {
```

This is not necessary. For linux this is a noop.
