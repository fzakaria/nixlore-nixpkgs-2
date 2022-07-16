From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Sat, 16 Jul 2022 23:46:53 +0000
Message-ID: <179375.rc922750161@nixpkgs.nixlore.dev>
In-Reply-To: <179375.rc922711357@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev> <179375.rc922711357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#discussion_r922750161
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10380,6 +10380,8 @@ in {
>  
>    tatsu = callPackage ../development/python-modules/tatsu { };
>  
> +  taxi = callPackage ../development/python-modules/taxi { };

I'm not sure what would be the best way to deal with this. Because taxi is a cli program and a library. The backends it supports call the taxi library to interface later with taxi. Here is an example backend: https://github.com/liip/taxi-zebra which imports taxi as a library for example.

However a backend needs to be present in the pythonpath of the taxi cli for it to work. because the cli has a list of backend it can try to call.

I'm not sure what would be the best way to go about this.
