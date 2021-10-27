From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Wed, 27 Oct 2021 02:04:06 +0000
Message-ID: <141240.c952472561@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#issuecomment-952472561
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't think it's a good idea to put the OLC database in `/etc`. If we *really* need a read-only configuration, we could just use a derivation to build it. Putting things in `/etc` just feels.. awkward. Afaik, the reason for most of the programs that write their configuration to `/etc` to do so is that they support hot reloading (which is not possible without putting the configuration file in a fixed location).
And I would argue that read-only configuration provides no obvious benefits and complicates the design of the module (thus reducing the maintainability). Putting the OLC database in `/var` works and is definitely simpler. And it's not like there's no precedence of putting configuration file in `/var` -- the PostgreSQL module does this as well.
