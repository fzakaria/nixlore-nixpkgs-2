From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Thu, 30 Jul 2020 16:46:57 +0000
Message-ID: <93293.c666518157@nixpkgs.nixlore.dev>
In-Reply-To: <93293@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#issuecomment-666518157
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 I didn't really look over this PR, but my setup runs pretty well with #87661 and these additional overrides:
> 
> ```nix
> {
>       serviceConfig = {
>         ExecStart = "${pkgs.rspamd}/bin/rspamd ${optionalString cfg.debug "-d"} -c /etc/rspamd/rspamd.conf -f";
>         Restart = "always";
> 
>         User = "rspamd";
>         Group = "rspamd";
> 
>         StateDirectory = "rspamd";
>         RuntimeDirectory = "rspamd";
> 
>         MemoryDenyWriteExecute = false;
>         SystemCallFilter = "@basic-io @file-system @network-io @system-service"; # @system-service is **probably** enough

@system-service includes the other 3.

>         PrivateNetwork = false;
>         RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
>       };
> }
> ```
