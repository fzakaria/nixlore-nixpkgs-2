From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Sat, 09 Jan 2021 23:26:54 +0000
Message-ID: <107769.c757383367@nixpkgs.nixlore.dev>
In-Reply-To: <107769@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-757383367
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Came here to report yet another ACME bug. After I finally had it all working upgrading to the latest NIxOS 20.09 broke my certs again!
> 
> ```
> Jan 09 23:12:52 kilgrave systemd[1]: Starting Renew ACME certificate for [redacted]...
> Jan 09 23:12:53 kilgrave acme-[redacted]-start[590]: 2021/01/09 23:12:53 Account [redacted] is not registered. Use 'run' to register a new account.
> ```
> 
> Is there anything I can provide from the logs or whatnot that will help?

Yes, can you please list the contents of `/var/lib/acme/.lego/accounts/${accountHash}/` and subdirectories for the failing cert? You can get the path by doing `systemctl cat acme-$cert.service | grep accounts`. Also can you please state if you have multiple certs configured on your system?
