From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: fix mangled pname/meta integrations
Date: Tue, 13 Sep 2022 13:20:09 +0000
Message-ID: <191003.rc969618903@nixpkgs.nixlore.dev>
In-Reply-To: <191003.rc969395881@nixpkgs.nixlore.dev>
References: <191003@nixpkgs.nixlore.dev> <191003.rc969395881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191003#discussion_r969618903
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -179,7 +179,7 @@ rec {
>      lib.extendDerivation true passthru (stdenv.mkDerivation {
>        src = unresholved;
>        version = unresholved.version;
> -      pname = "resholved-${unresholved.pname}";
> +      name = "resholved-${unresholved.name}";

I could flip the distinction over to prefixing the "unresholved" name. I think it's less helpful there, but it meets my meta goal of making the dependency graph easier to read.
