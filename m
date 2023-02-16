From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dont run cppcheck linter
Date: Thu, 16 Feb 2023 04:45:17 +0000
Message-ID: <216543.rc1107998254@nixpkgs.nixlore.dev>
In-Reply-To: <216543.patch.02124bbb7ea7@nixpkgs.nixlore.dev>
References: <216543@nixpkgs.nixlore.dev> <216543.patch.02124bbb7ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216543#discussion_r1107998254
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/rsstail/default.nix b/pkgs/applications/networking/feedreaders/rsstail/default.nix
> @@ -21,15 +20,16 @@ stdenv.mkDerivation {
>    makeFlags = [ "prefix=$(out)" ];
>    enableParallelBuilding = true;
>  
> -  doCheck = true;
> +  # just runs cppcheck linter
> +  doCheck = false;

**❔ question:**

Sorry I'm newbie here, but sometimes we set it to false (this), sometimes isn't defined (migraphx), and in sqlitecpp is true.
migraphx will check it?
sqlitecpp will not fail?
