From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: Init at 1.1.1
Date: Mon, 29 Mar 2021 23:04:11 +0000
Message-ID: <117960.rc603668847@nixpkgs.nixlore.dev>
In-Reply-To: <117960.patch.72597be75156@nixpkgs.nixlore.dev>
References: <117960@nixpkgs.nixlore.dev> <117960.patch.72597be75156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117960#discussion_r603668847
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/giph/default.nix b/pkgs/applications/video/giph/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    withSlop
> +    slop
> +  ++ lib.optional
> +    withNotify
> +    libnotify
> +  ++ lib.optional
> +    withPgrep
> +    procps;

shell scripts don't need to declare buildInputs for the executables they use at runtime. see also: https://github.com/NixOS/nixpkgs/pull/117348 and  [Nix manual "complete dependencies"](https://nixos.org/manual/nix/stable/#idm140737322654464)
