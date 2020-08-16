From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 19:46:42 +0000
Message-ID: <94610.c674569355@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-674569355
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I'm surprised that this PR caused changes here. Could you post the shell commands to reproduce after deployment? I'm assuming something like:
> 
> ```
> slapadd -F /etc/openldap/slapd.d -n0 -l ./config.ldif.txt
> slaptest -u -F /etc/openldap/slapd.d
> ```
> 
> Anything else? Are you using a `declarativeContents`?
> 
> Could you try loading your schema with `extraConfig` (i.e. `include /path/to/my/mySchema.schema`)? The conversion using `slaptest` should handle this.

I did not use `include` but put them directly with extraConfig in the file. See this for example:

https://github.com/Mic92/dotfiles/blob/711f8d5e20fb543267ed0620b9ee0c139675ef27/nixos/eve/modules/home-assistant/ldap.nix#L12
