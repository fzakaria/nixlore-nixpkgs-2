From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: init at 2.23.0
Date: Sat, 27 May 2023 22:10:45 +0000
Message-ID: <234506.rc1208159472@nixpkgs.nixlore.dev>
In-Reply-To: <234506.patch.11f7b66fdf3a@nixpkgs.nixlore.dev>
References: <234506@nixpkgs.nixlore.dev> <234506.patch.11f7b66fdf3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234506#discussion_r1208159472
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +        repo = "filebrowser";
> +        rev = "v${version}";
> +        sha256 = "sha256-xhBIJcEtxDdMXSgQtLAV0UWzPtrvKEil0WV76K5ycBc=";
> +    } + "/frontend";
> +
> +    npmDepsHash = "sha256-acNIMKHc4q7eiFLPBtKZBNweEsrt+//0VR6dqwXHTvA=";
> +
> +    NODE_OPTIONS = "--openssl-legacy-provider";

Hm, why is it needed? We have EOLed Node.js 16 which I believe is the last affected by this issue now.
