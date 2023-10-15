From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Sun, 15 Oct 2023 01:25:58 +0000
Message-ID: <259855.rc1359696912@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1359690283@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1359690283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1359696912
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  sha256 = {
> +    x86_64-linux = "VmJa0DqnFSzq4wJ+HchguDK4tMeKP/XaE2MidXfootM=";
> +    aarch64-linux = "LdXfhZK4n8HqN1u/rKIIZhFk7fREXbTuAzyvvhFR6Lo=";
> +  }.${system} or throwSystem;
> +
> +in stdenv.mkDerivation rec {
> +  displayname = "XPipe";

Maybe it could be placed in the prepending let block to avoid confusion (or just replaced with literals if it's not going to change anyway)?
