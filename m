From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Tue, 11 Aug 2020 04:11:07 +0000
Message-ID: <94610.c671713178@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-671713178
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, the reason seems to be here:
> 
> ```
> ldapAttrsType = types.submodule {
>   children = mkOption {
>     # If I replace this with just types.attrs, the error does not occur
>     type = types.attrsOf ldapAttrsType;
>   };
> };
> ```
> 
> Is there a way to override the documentation type for this case, so it doesn't go into the infinite recursion here?

Maybe `lazyAttrsOf`? https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/home-assistant.nix#L106
Don't ask me what it does but it seems to support recursion. @Infinisil might have better insights on this.
