From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea doesn't work for user other than `gitea`
Date: Sun, 20 Nov 2022 18:09:09 +0000
Message-ID: <201672.c1321204056@nixpkgs.nixlore.dev>
In-Reply-To: <201672@nixpkgs.nixlore.dev>
References: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672#issuecomment-1321204056
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using this module

all services work like this ...
each service creates a user with the same name as the service

the nginx service creates user nginx,
the ftp service creates user ftp,
...

> improve the experience of using this module for the first time.

maybe the docs could be improved

the [nixos docs](https://nixos.org/manual/nixos/stable/) mention `users.users.` in some places

> All users that should have permission to change network settings must belong to the networkmanager group:
> 
> ```nix
> users.users.alice.extraGroups = [ "networkmanager" ];
> ```

> ```nix
> # /var/lib/acme/.challenges must be writable by the ACME user
> # and readable by the Nginx user. The easiest way to achieve
> # this is to add the Nginx user to the ACME group.
> users.users.nginx.extraGroups = [ "acme" ];
> ```

so maybe you can use

```nix
users.users.gitea.extraGroups = [ "git" ];
```

... or whatever it is youre actually trying to do

why should `gitea` not run under the gitea user?
why should `/var/lib/gitea` not be owned by the gitea user?
