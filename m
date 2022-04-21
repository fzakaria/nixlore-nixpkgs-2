From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 20:43:47 +0000
Message-ID: <169618.rc855578666@nixpkgs.nixlore.dev>
In-Reply-To: <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855578666
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -2,64 +2,101 @@
> [...]
> -  };
> +  src = sources.${stdenv.hostPlatform.system};
>  
> -  nativeBuildInputs = [
> -    dpkg
> -    autoPatchelfHook
> -  ];
> +  nativeBuildInputs = lib.optional stdenv.isLinux [ dpkg ];

`optional` → `optionals`, otherwise you have list of lists.
