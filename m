From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepathy-qt: 0.9.7 -> 0.9.8
Date: Thu, 02 Jul 2020 00:03:13 +0000
Message-ID: <91957.rc448676787@nixpkgs.nixlore.dev>
In-Reply-To: <91957.patch.e2c742329f5d@nixpkgs.nixlore.dev>
References: <91957@nixpkgs.nixlore.dev> <91957.patch.e2c742329f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91957#discussion_r448676787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -566,7 +566,8 @@ mapAliases ({
>    telepathy_idle = telepathy-idle; # added 2018-02-25
>    telepathy_logger = telepathy-logger; # added 2018-02-25
>    telepathy_mission_control = telepathy-mission-control; # added 2018-02-25
> -  telepathy_qt = telepathy-qt; # added 2018-02-25
> +  telepathy-qt = libsForQt5.telepathy; # added 2020-07-01
> +  telepathy_qt = libsForQt5.telepathy; # added 2018-02-25

I would just add

```suggestion
  telepathy-qt = throw "telepathy-qt no longer supports Qt4"; # added 2020-07-01
  telepathy_qt = telepathy-qt;
```

since it is a different package.
