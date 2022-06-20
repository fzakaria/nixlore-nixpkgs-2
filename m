From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 17:32:26 +0000
Message-ID: <177578.rc901884134@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156719@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901884134
X-GitHub-Login: Rotaerk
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

The purpose of having the github rev and hash as separate attributes is so that a package defined through `godot.overrideAttrs` can override them.  (They're in passthru specifically because they're not directly used within any of the phases.  But this doesn't make them any less overridable.)

Without this, the overriding package would have to override `src` with a full fetchFromGitHub call.  These attributes allow the override to say "use the same GitHub source as the base package, but a different revision", without repeating the owner and repo.  Also it doesn't *prevent* the overriding package from using a full fetchFromGitHub call:  it can still override src if it wants to change to a completely different way of obtaining the source.
