From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:25:03 +0000
Message-ID: <188272.rc958478640@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958478640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
> @@ -0,0 +1,431 @@
> [...]
> +  (
> +    let
> +      goVersion = goMod.go;
> +      goAttr = "go_" + (replaceStrings [ "." ] [ "_" ] goVersion);
> +    in
> +    (
> +      if hasAttr goAttr pkgs then pkgs.${goAttr}
> +      else trace "go.mod specified Go version ${goVersion} but doesn't exist. Falling back to ${pkgs.go.version}." pkgs.go

Doesn't go support building older versions with newer compilers? At least I never had problems when a project eg specified go 1.16 and I am using 1.18 locally. The other way around would be more problematic especially when generics are used. For that reason I think we should always default to the latest go version available and hard error if the go.mod version is newer than the one in nixpkgs. Also I don't think we should build a package with go 1.17 only because the go.mod specifies it and it also works flawlessly with go 1.18.
