From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sat, 12 Nov 2022 05:46:34 +0000
Message-ID: <197613.rc1020679646@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1020679646
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coder/default.nix b/pkgs/applications/misc/coder/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +    NODE_ENV=production node node_modules/.bin/vite build
> +    cd ..
> +  '';
> +
> +  tags = [ "embed" ];
> +
> +  nativeBuildInputs = with pkgs; [

Please add all the dependencies individually instead of `pkgs`.
