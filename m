From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nuget-to-nix: init
Date: Fri, 13 Aug 2021 07:08:05 +0000
Message-ID: <133588.rc688293142@nixpkgs.nixlore.dev>
In-Reply-To: <133588.patch.1ad800d91980@nixpkgs.nixlore.dev>
References: <133588@nixpkgs.nixlore.dev> <133588.patch.1ad800d91980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133588#discussion_r688293142
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nuget-to-nix/default.nix b/pkgs/build-support/nuget-to-nix/default.nix
> @@ -0,0 +1,6 @@
> +{ runCommand }:
> +
> +runCommand "nuget-to-nix" { preferLocalBuild = true; } ''
> +  mkdir -p $out/bin
> +  cp ${./nuget-to-nix.sh} $out/bin/nuget-to-nix

```suggestion
  install -D -m755 ${./nuget-to-nix.sh} $out/bin/nuget-to-nix
```
