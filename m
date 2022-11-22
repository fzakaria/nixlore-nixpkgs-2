From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea doesn't work for user other than `gitea`
Date: Tue, 22 Nov 2022 12:58:24 +0000
Message-ID: <201672.c1323640495@nixpkgs.nixlore.dev>
In-Reply-To: <201672@nixpkgs.nixlore.dev>
References: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672#issuecomment-1323640495
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> simple: services.gitea.user = "git"; etc

This is what I'm doing now:
```
  users.users.git = {
    description = "Git Service";
    home = config.services.gitea.stateDir;
    useDefaultShell = true;
    group = "gitea";
    isSystemUser = true;
  };
  
  services.gitea = {
    ...
    user = "git";
    ...
    database = {
      ...
      user = "git";
      name = "git";
      ...
    };
```
https://github.com/RyanGibb/nixos/blob/31044ebbfca3f257b63f13e554c37c4349e9aca6/modules/services/gitea.nix#L12-L49

But it's not the most ergonomic.

> still, you will have to configure this manually
> because "all services work like this" (services are isolated by system users)

I don't think just because all the other services work like this doesn't mean this one has to. We could still isolate the service with a system user while customizing the name of said user.

> complex: find a way to alias the virtual user "git" to the internal user "gitea"

This sounds horrible :-) And I believe gitea is already doing some of this magic behind the scenes, so I'm loath to add more on top of this. I'm already proxying the public port 22 to the internal gitea ssh server (and using a vpn interface for shell access):
```
iptables -A PREROUTING -t nat -i enp1s0 -p tcp --dport 22 -j REDIRECT --to-port ${builtins.toString giteaSshPort}
ip6tables -A PREROUTING -t nat -i enp1s0 -p tcp --dport 22 -j REDIRECT --to-port ${builtins.toString giteaSshPort}
# proxy locally originating outgoing packets
iptables -A OUTPUT -d <local ipv4> -t nat -p tcp --dport 22 -j REDIRECT --to-port ${builtins.toString giteaSshPort}
ip6tables -A OUTPUT -d <local ipv6> -t nat -p tcp --dport 22 -j REDIRECT --to-port ${builtins.toString giteaSshPort}
```
https://github.com/RyanGibb/nixos/blob/31044ebbfca3f257b63f13e554c37c4349e9aca6/hosts/vps/default.nix#L74-L79
