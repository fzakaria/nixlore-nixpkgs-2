From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Thu, 06 Aug 2020 10:50:20 +0000
Message-ID: <93457.rc466328672@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465856187@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465856187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r466328672
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/profiles.nix b/nixos/modules/security/apparmor/profiles.nix
> @@ -0,0 +1,335 @@
> [...]
> +    ${etcRule {path="python3.2"; trail="/**";}}
> +    ${etcRule {path="python3.3"; trail="/**";}}
> +    ${etcRule {path="python3.4"; trail="/**";}}
> +    ${etcRule {path="python3.5"; trail="/**";}}
> +    ${etcRule {path="python3.6"; trail="/**";}}
> +    ${etcRule {path="python3.7"; trail="/**";}}
> +    ${etcRule {path="python3.8"; trail="/**";}}
> +    ${etcRule {path="python3.9"; trail="/**";}}

I would say that this profile falls under the [introductive comment](https://github.com/NixOS/nixpkgs/pull/93457/commits/1c09929bea22619bdd522afb44600f7b775dc9a2#diff-0a843295647e2675849451220fba266dR16) saying that I generally don't know the rules which are relevant, and likely that those current rules are incorrect or useless. Hence I would not add a comment to say what to do except investigate on how `/etc/pythonX.Y` is generated on NixOS, if it ever is. Those present rules match a configuration where `/etc/pythonX.Y` is a symlink, like it is for instance  the case with `/etc/systemd/system -> /etc/static/systemd/system`, but maybe NixOS/Python people would generate it otherwise, eg. `environment.etc."pythonX.Y/foo".text = "bar"`. Maybe we should simply remove those rules and let correct ones be added by a later PR once the `/etc/pythonX.Y` setup has been elucidated.
