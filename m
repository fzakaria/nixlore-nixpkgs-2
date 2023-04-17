From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Mon, 17 Apr 2023 19:57:33 +0000
Message-ID: <199379.rc1169211171@nixpkgs.nixlore.dev>
In-Reply-To: <199379.rc1019648841@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.rc1019648841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1169211171
X-GitHub-Login: huantianad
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

Maybe try something like this?
```suggestion
  cmakeFlags = [
    "-DPipeWire_INCLUDE_DIRS=${pipewire.dev}/include/pipewire-0.3"
    "-DSpa_INCLUDE_DIRS=${pipewire.dev}/include/spa-0.2"
  ];
```
