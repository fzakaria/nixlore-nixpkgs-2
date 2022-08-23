From: "badcold" <badcold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of custom home option in transmission result failed to set up mount namespacing error
Date: Tue, 23 Aug 2022 17:53:18 +0000
Message-ID: <183429.c1224467996@nixpkgs.nixlore.dev>
In-Reply-To: <183429@nixpkgs.nixlore.dev>
References: <183429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183429#issuecomment-1224467996
X-GitHub-Login: badcold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly related, I think whatever kind of hardening this service is using also makes impossible to save specific files outside of /var/lib/transmission. Even if the destination directory is owned `transmission:transmission` or properly set up using ACLs it won't work.
> 
> ```
> Couldn't create "/every": Read-only file system (/build/source/libtransmission/file-posix.c:243)
> Couldn't create "/every/component": Read-only file system (/build/source/libtransmission/fdlimit.c:174)
> Couldn't create "/every/component/up": Read-only file system (/build/source/libtransmission/fdlimit.c:174)
> Couldn't create "/every/component/up/to": Read-only file system (/build/source/libtransmission/fdlimit.c:174)
> Couldn't create "/every/component/up/to/destination": Read-only file system (/build/source/libtransmission/fdlimit.c:174)
> ```

I don't think it's related but it's certainly an issue: I've opened #188059.

@pio2398 While trying all kinds of things for the issue above I've managed to use a custom home option successfully. Maybe you've set the settingsDir to an absolute path? Try adding --show-trace to your nixos-rebuild switch, it could help.
This is what transmission-prestart does as far as I can tell:

```
set -eu${lib.optionalString (cfg.settings.message-level >= 3) "x"}
${pkgs.jq}/bin/jq --slurp add ${settingsFile} '${cfg.credentialsFile}' |
install -D -m 600 -o '${cfg.user}' -g '${cfg.group}' /dev/stdin '${cfg.home}/${settingsDir}/settings.json'
```
