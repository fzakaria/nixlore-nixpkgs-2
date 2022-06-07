From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rwc: init at 0.2
Date: Tue, 07 Jun 2022 01:09:15 +0000
Message-ID: <176624.rc890680471@nixpkgs.nixlore.dev>
In-Reply-To: <176624.rc890669519@nixpkgs.nixlore.dev>
References: <176624@nixpkgs.nixlore.dev> <176624.rc890669519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176624#discussion_r890680471
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rwc/default.nix b/pkgs/tools/system/rwc/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Report when files are changed";
> +    license = licenses.publicDomain;
> +    platforms = platforms.all;

Come to think of it, it should probably be `platforms.linux` since it's a Linux-specific API, actually.
