From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Thu, 10 Nov 2022 21:57:09 +0000
Message-ID: <199379.rc1019648841@nixpkgs.nixlore.dev>
In-Reply-To: <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1019648841
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  NIX_CFLAGS_COMPILE = [
> +    "-I${pipewire.dev}/include/pipewire-0.3"
> +    "-I${pipewire.dev}/include/spa-0.2"
> +    "-Wno-pedantic" # Fails without flag
> +  ];

I don't know if this is the best way to do this, but the build fails without it.
