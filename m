From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 23:12:29 +0000
Message-ID: <137133.rc705782323@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705735921@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705735921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705782323
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,89 @@
> +# SOURCE: https://github.com/NixOS/nixpkgs/pull/92787/files
> +
> +{ stdenv, lib, fetchFromGitHub, makeWrapper
> +
> +# Dependencies

I like the idea of separating the imported packages by what the program/runtime dependencies and what the build dependencies are. Also the author of `linux-router` is listing the wifi hotspot dependencies separately, maybe because they can be considered optional, when you don't have Wifi. Would it make sense to add `useWifiDependencies = true;` and then have another package like:

```nix
  linux-router = callPackage ../tools/networking/linux-router { useWifiDependencies = false; };
```
