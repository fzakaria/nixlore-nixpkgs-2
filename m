From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Fri, 01 Jan 2021 21:48:26 +0000
Message-ID: <108164.rc550810725@nixpkgs.nixlore.dev>
In-Reply-To: <108164.rc550809697@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev> <108164.rc550809697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#discussion_r550810725
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "solanum-ircd";
> +    repo = pname;
> +    rev = "551e5a146eab4948ce4a57d87a7f671f2d7cc02d";
> +    sha256 = "14cd2cb04w6nwck7q49jw5zvifkzhkmblwhjfskc2nxcdb5x3l96";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace include/defaults.h --replace 'PKGLOCALSTATEDIR "' '"/var/lib/solanum'

As soon as I set `--localstatedir=/var/lib/solanum` it want's to `mkdir` that.

```
test -d /var/lib/solanum/log/solanum || mkdir -p /var/lib/solanum/log/solanum
mkdir: cannot create directory '/var': Permission denied
```
