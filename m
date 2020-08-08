From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sat, 08 Aug 2020 21:31:20 +0000
Message-ID: <92782.rc467506077@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467493809@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467493809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r467506077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -57,18 +60,20 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  configureFlags = [
> -    "--localstatedir=/var"
> -    "--sysconfdir=/etc"
> -  ];
> +  configureFlags = [ "--localstatedir=/var" "--sysconfdir=/etc" ]
> +    ++ optional withCloud "--enable-cloud";

I do not think there is a policy. There are few legitimate reasons for having the options overridable (when it makes the closure significantly larger, when it adds an unfree dependency to otherwise free package…) but most of the time it looks to me like a cargo-cult.

I typically ask myself: “Would someone want to disable this feature? If there were an overridable option, would someone bother overriding it? Are the benefits commensurate with the added complexity to the expression?” I would only add an option when I answered “Yes” to all three of the questions.

But in the end, the decision is up to the maintainers of each individual package, since they will bear the complexity.
