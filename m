From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 26 Nov 2021 07:50:16 +0000
Message-ID: <124602.c979759923@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#issuecomment-979759923
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Didn't know about this pr
> > > In #146642 I add the ability to create a user and a hashed password when running nixos-generate-config which imo is a better solution
> > 
> > 
> > It won't cover existing configurations and will leak user password to nix store, which is questionable default from a security POV.
> 
> It won't leak the password because it uses mkpasswd to generate a hashed password

There is a reason why `/etc/shadow` is not readable by all users. Hashed user passwords in /nix/store is basically `chmod +r /etc/shadow`. This should be an opt-in, not default.
