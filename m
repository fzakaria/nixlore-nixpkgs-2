From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Mon, 27 Jul 2020 21:01:10 +0000
Message-ID: <94022.rc461167299@nixpkgs.nixlore.dev>
In-Reply-To: <94022.patch.87be60db4047@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev> <94022.patch.87be60db4047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#discussion_r461167299
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -376,20 +376,10 @@ in
> [...]
>        description = ''
> -        The name of the machine. Leave it empty if you want to obtain it from a
> -        DHCP server (if using DHCP). The hostname must be a valid DNS label (see
> -        RFC 1035 section 2.3.1: "Preferred name syntax") and as such must not
> -        contain the domain part. This means that the hostname must start with a
> -        letter, end with a letter or digit, and have as interior characters only
> -        letters, digits, and hyphen. The maximum length is 63 characters.
> -        Additionally it is recommended to only use lower-case characters.

I would still keep that part or a similar version as a recommendation (or at least refer to `hostname(5)`).
