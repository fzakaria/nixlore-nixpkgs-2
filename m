From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.7.0 -> 2.8.0
Date: Thu, 04 Jun 2020 21:19:31 +0000
Message-ID: <89504.rc435557812@nixpkgs.nixlore.dev>
In-Reply-To: <89504.patch.f71d9240b00f@nixpkgs.nixlore.dev>
References: <89504@nixpkgs.nixlore.dev> <89504.patch.f71d9240b00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89504#discussion_r435557812
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
> @@ -80,7 +80,8 @@ let
>      '';
>  
>      # TimeoutErrors on slow machines -> aarch64
> -    doCheck = !stdenv.isAarch64;
> +    # 2.8.0 has broken tests: https://github.com/buildbot/buildbot/pull/5322
> +    doCheck = !stdenv.isAarch64 && version != "2.8.0";

I would rather just checkout source if that's not too much of an issue. Or give upstream some time to issue a patch update
