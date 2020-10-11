From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: use upstream systemd unit
Date: Sun, 11 Oct 2020 14:49:29 +0000
Message-ID: <100060.rc502925315@nixpkgs.nixlore.dev>
In-Reply-To: <100060.rc502883080@nixpkgs.nixlore.dev>
References: <100060@nixpkgs.nixlore.dev> <100060.rc502883080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100060#discussion_r502925315
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsdist.nix b/nixos/modules/services/networking/dnsdist.nix
> @@ -35,25 +35,18 @@ in {
> [...]
> -        AmbientCapabilities="CAP_NET_BIND_SERVICE";
> -        CapabilityBoundingSet="CAP_NET_BIND_SERVICE";
> -        ExecStart = "${pkgs.dnsdist}/bin/dnsdist --supervised --disable-syslog --config ${configFile}";
> -        ProtectHome=true;
> -        RestrictAddressFamilies="AF_UNIX AF_INET AF_INET6";
> -        LimitNOFILE="16384";
> -        TasksMax="8192";
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" "CAP_SETGID" "CAP_SETUID" ];

They are not.

https://dnsdist.org/running.html
> dnsdist can drop privileges using the --uid and --gid command line switches to ensure it does not run with root privileges. Note that dnsdist drops its privileges after parsing its startup configuration and binding its listening and initial newServer() sockets as user root. It is highly recommended to create a system user and group for dnsdist. Note that most packaged versions of dnsdist already create this user.

Specifically, you can see from [this commit](https://github.com/PowerDNS/pdns/pull/7820/files#diff-6788ff0c0758df99586902c3eb978366L23) in [this PR](https://github.com/PowerDNS/pdns/pull/7820) they are not required anymore.

**NOTE:** I don't run `powerdns` or `dnsdist`, but have been evaluating the possibility of using them and noticed they were out of date in NixOS when compared to upstream (or other distros, for that matter).
