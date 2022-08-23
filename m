From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 03:58:14 +0000
Message-ID: <182889.c1223503478@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1223503478
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the content of `/nix/store/lw3fkq29vacslwai4vqmpkw1ir4n26d9-nix-2.10.3/share/nix/sandbox/sandbox-network.sb`?


```
$ cat /nix/store/lw3fkq29vacslwai4vqmpkw1ir4n26d9-nix-2.10.3/share/nix/sandbox/sandbox-network.sb
; Allow local and remote network traffic.
(allow network* (local ip) (remote ip))

; Allow access to /etc/resolv.conf (which is a symlink to
; /private/var/run/resolv.conf).
(allow file-read-metadata
       (literal "/var")
       (literal "/etc")
       (literal "/etc/resolv.conf")
       (literal "/private/etc/resolv.conf"))

(allow file-read*
       (literal "/private/var/run/resolv.conf"))

; Allow DNS lookups.
(allow network-outbound (remote unix-socket (path-literal "/private/var/run/mDNSResponder")))

; Allow access to trustd.
(allow mach-lookup (global-name "com.apple.trustd"))
```
