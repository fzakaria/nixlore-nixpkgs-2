From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Thu, 23 Jul 2020 01:40:47 +0000
Message-ID: <93619.rc459173841@nixpkgs.nixlore.dev>
In-Reply-To: <93619.rc458598754@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev> <93619.rc458598754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#discussion_r459173841
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation {
> +  pname   = "go-task";
> +  version = "2.8.1";
> +
> +  src = fetchurl {
> +    url    = "https://github.com/go-task/task/releases/download/v2.8.1/task_linux_amd64.tar.gz";
> +    sha256 = "1fhshi5y7lg479b2lg02swc7alwwgvn1gm4h9yq2bnx6hppnkjn7";
> +  };

I tried with `buildGoModule` first, as it does seem to be a go module, but it was unsuccessful in building `subPackages`. I tried to do it with `buildGoPackage` instead (leveraging `vgo2nix`), and it seems like it has mostly worked, but one thing I've noticed is when running `task --version` it produces `Task version: master` instead of the actual version of the tool. From looking into it a little, it seems like `GoReleaser` pulls the version from the most recent tag and injects it somehow into the build. I'm not terribly familiar with golang packages unfortunately and I haven't been able to determine how it does that, or how to replicate that behavior.
