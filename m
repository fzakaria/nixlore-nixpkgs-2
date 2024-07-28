From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Sun, 28 Jul 2024 10:10:32 +0000
Message-ID: <117578.c2254460978@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-2254460978
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried getting this to work, but by now it doesn't even seem to work anymore even when disabling all the hardening flags. I'm still getting:
```
Jul 28 17:05:37 grmpf-nix [648252]: pam_unix(nginx:auth): authentication failure; logname= uid=60 euid=60 tty= ruser= rhost=127.0.0.1  user=grmpf
Jul 28 17:05:39 grmpf-nix nginx[648252]: 2024/07/28 17:05:37 [error] 648252#648252: *1 PAM: user 'grmpf' - not authenticated: Authentication failure, client: 127.0.0.1, server: localhost, request: "GET / HTTP/1.1", host: "localhost"
```

At the same tie, this works fine: `sudo -u nginx pamtester nginx grmpf authenticate`
