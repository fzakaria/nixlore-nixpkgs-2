From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Thu, 02 Mar 2023 11:13:43 +0000
Message-ID: <208363.c1451700336@nixpkgs.nixlore.dev>
In-Reply-To: <208363@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#issuecomment-1451700336
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I added a settings options and reflected the existing default options.  Also I reformatted the source code file. 
Todo would be to add better types reflecting the possible options, e.g. for `security.loginDefs.chfnRestrict`. @SuperSandro2000 , @JamieMagee what do you say. 

Do you have a hint for type checking CHFN_RESTRICT?

Probably something with custom types or types.strMatching, but I never did this via the nix language.

```
CHFN_RESTRICT (string)
           This parameter specifies which values in the gecos field of
           the /etc/passwd file may be changed by regular users using
           the chfn program. It can be any combination of letters f, r,
           w, h, for Full name, Room number, Work phone, and Home phone,
           respectively. For backward compatibility, yes is equivalent
           to rwh and no is equivalent to frwh. If not specified, only
           the superuser can make any changes. The most restrictive
           setting is better achieved by not installing chfn SUID.
```
Also, how would one check if `chfn` is installed? I think it comes with the `util-linux` package.
