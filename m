From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 29 Jan 2023 01:07:55 +0000
Message-ID: <209192.c1407527616@nixpkgs.nixlore.dev>
In-Reply-To: <209192@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#issuecomment-1407527616
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wanted to try this PR out but I can't seem to get cockpit to start. It fails with the following error (`journalctl -xeu cockpit`):
> 
> ```
> cockpit-certificate-ensure[18186]: /nix/store/pcrdnacm4vrz14jcd0x90azcpwzkd2gi-cockpit-282.1/libexec/.cockpit-certificate-helper-wrapped: line 25: sscg: command not found
> cockpit-certificate-ensure[18187]: .......+..+.+........+.+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*.....+....+...+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*.>
> cockpit-certificate-ensure[18187]: .+.....+....+.....+.+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*....+...+....+...+.....+.......+.....+.......+.....+.+.....+...............+....+...>
> cockpit-certificate-ensure[18187]: -----
> cockpit-certificate-ensure[18188]: mv: cannot move '0-self-signed.cert' to '/etc/cockpit/ws-certs.d/0-self-signed.cert': No such file or directory
> cockpit-certificate-ensure[18178]: cockpit-certificate-ensure: /nix/store/pcrdnacm4vrz14jcd0x90azcpwzkd2gi-cockpit-282.1/libexec/cockpit-certificate-helper exited with non-zero status 1
> systemd[1]: cockpit.service: Control process exited, code=exited, status=1/FAILURE
> ```

Found the problem. That folder is not created automatically, and that problem only happens if you use cockpit over HTTPS.

I didn't realize it because I am using nginx to use subdomains in my setup, then it proxy pass to the http port.
