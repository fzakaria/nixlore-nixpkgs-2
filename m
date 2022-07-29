From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 29 Jul 2022 20:53:30 +0000
Message-ID: <181963.rc933610057@nixpkgs.nixlore.dev>
In-Reply-To: <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r933610057
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [ git ];
> +
> +  doCheck = true;
> +  checkInputs = [ bashInteractive glibcLocales ];
> +  preCheck = "export LC_ALL=en_US.UTF-8";
> +
> +  installFlags = [ "INSDIR=$(out)/share" ];

```suggestion
  installFlags = [ "PREFIX=$(out)" ];
```
