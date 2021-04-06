From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Tue, 06 Apr 2021 18:20:02 +0000
Message-ID: <116758.rc608080949@nixpkgs.nixlore.dev>
In-Reply-To: <116758.patch.739df9658847@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev> <116758.patch.739df9658847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#discussion_r608080949
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,67 +1,115 @@
> [...]
> +    name = "jruby-maven-repository";
> +    buildInputs = [ jre maven ];
>  
> -  version = "9.2.16.0";
> +    src = jruby-src;
> +    buildPhase = ''
> +      mkdir $out
> +      mvn -Pdist -Dmaven.repo.local=$out -Dmaven.wagon.rto=5000

Removed the loop here.
