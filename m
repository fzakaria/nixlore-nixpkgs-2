From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: Do not hardcode default zone access
Date: Tue, 07 Dec 2021 20:12:57 +0000
Message-ID: <132265.c988232963@nixpkgs.nixlore.dev>
In-Reply-To: <132265@nixpkgs.nixlore.dev>
References: <132265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132265#issuecomment-988232963
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quote from [here](https://bind9.readthedocs.io/en/v9_16_5/reference.html#access-control):

> `allow-query`: This specifies which hosts are allowed to ask ordinary DNS questions. `allow-query` may also be specified in the `zone` statement, in which case it overrides the `options allow-query` statement. If not specified, the default is to allow queries from all hosts.

However, we do have an `options allow-query` statement:
https://github.com/NixOS/nixpkgs/blob/00a904f61bd9880bc388edf4ef1aa13b02767256/nixos/modules/services/networking/bind.nix#L57-L60

And its value is set to the `services.bind.cacheNetworks`:
https://github.com/NixOS/nixpkgs/blob/00a904f61bd9880bc388edf4ef1aa13b02767256/nixos/modules/services/networking/bind.nix#L54

And also looking at https://github.com/NixOS/nixpkgs/pull/71828 gives me a clear picture: The PR in its current state would change `allow-query` for all zones from all hosts to just the hosts specified in `services.bind.cacheNetworks`, meaning that for the zones this name server declares, including zones for which it is authoritative, would only be queryable by a whitelisted set of networks. As such, DNS would break, since all the public resolvers likely won't be allowed to query the servers authoritative domains anymore.

@max-privatevoid I'd suggest reconsidering if you really need to modify this value considering the above. If you do, as in, you want to only allow specific networks to be able to resolve your authoritative domains, then you should do that by introducing another option in the bind zone submodule which can control this value.
