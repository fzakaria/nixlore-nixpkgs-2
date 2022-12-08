From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Thu, 08 Dec 2022 20:29:05 +0000
Message-ID: <178258.rc1043797519@nixpkgs.nixlore.dev>
In-Reply-To: <178258.rc1041747196@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.rc1041747196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r1043797519
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +  mitamaCppResult = fetchFromGitHub {
> +    owner = "LoliGothick";
> +    repo = "mitama-cpp-result";
> +    rev = "v9.3.0";
> +    sha256 = "sha256-CWYVPpmPIZZTsqXKh+Ft3SlQ4C9yjUof1mJ8Acn5kmM=";
> +  };
> +
> +  ninja = fetchFromGitHub {

Well, I don't know precisely what you want.
If you need the raw source code, you can e.g. use `ninja.src`. 
However, if by any reason you need a particular source that is not provided by us (say, a bleeding edge, not-yet-released ninja), you can do as you did here: `fetchFromGitHub {...}`.

I am more concerned about how this software is made. Using vendoring and bundling is a bit unusual, and, [according to some manuals](https://gist.github.com/datagrok/8577287), [a bad practice](https://blogs.gentoo.org/mgorny/2021/02/19/the-modern-packagers-security-nightmare/).

(Technically, this is not vendoring, because vendoring is (by definition) keeping a copy of the extra code, whereas you are keeping a link plus a recipe of how to retrieve it.)

But this is not my concern, indeed. Do as you was doing before.
