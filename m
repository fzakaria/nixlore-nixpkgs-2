From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Fri, 23 Dec 2022 07:25:07 +0000
Message-ID: <205376.rc1056100561@nixpkgs.nixlore.dev>
In-Reply-To: <205376.rc1056073529@nixpkgs.nixlore.dev>
References: <205376@nixpkgs.nixlore.dev> <205376.rc1056073529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376#discussion_r1056100561
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libax25/default.nix b/pkgs/development/libraries/libax25/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, glibc
> +, static ? stdenv.hostPlatform.isStatic

Initially I was concerned with some downstream package's dependency on`libax25` and requiring it to be built statically vs not to satisfy the build dependencies. However, it doesnt look like thats a hard requirement (https://github.com/la5nta/pat/blob/master/make.bash#L36-L54) and inlining `stdenv.hostPlatform.isStatic` should be fine.
