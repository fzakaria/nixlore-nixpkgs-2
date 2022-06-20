From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 12:49:36 +0000
Message-ID: <177578.rc901626861@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156719@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901626861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -19,30 +19,48 @@
> [...]
> +    sha256 = self.passthru.githubSha256;
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [
> +  passthru = {
> +    githubRev = "${self.version}-stable";
> +    githubSha256 = "sha256-3AESLzqozi7Fc80u8Ml3ergZMkIhHy4tNlRe/3FsE6k=";

It should be set in inputs but I don't think we even need that if we use a full fetchFromGitHub in the other packages which is also was more flexible.
