From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 02 Aug 2022 01:05:26 +0000
Message-ID: <177578.rc935026731@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1058002697@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1058002697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r935026731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,103 +1,146 @@
> [...]
> +    githubRev = "${self.version}-stable";
> +    githubSha256 = "sha256-3AESLzqozi7Fc80u8Ml3ergZMkIhHy4tNlRe/3FsE6k=";
> +
> +    sconsFlagSet = {
> +      target = "release_debug";
> +      platform = "x11";
> +      tools = true;
> +      touch = libXi != null;

libXi is a package, right? Then it should never be null.
