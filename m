From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edge-runtime: init at 1.6.7
Date: Fri, 14 Jul 2023 10:04:57 +0000
Message-ID: <242442.rc1263550752@nixpkgs.nixlore.dev>
In-Reply-To: <242442.rc1261585119@nixpkgs.nixlore.dev>
References: <242442@nixpkgs.nixlore.dev> <242442.rc1261585119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242442#discussion_r1263550752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/edge-runtime/default.nix b/pkgs/development/web/edge-runtime/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +let
> +  pname = "edge-runtime";
> +  version = "1.6.6";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;

Using rec here is not actually a problem unless you are referring to overlays in which case let is not changing the behaviour.
