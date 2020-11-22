From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login and sudo failures possibly due to pam_ccreds issue
Date: Sun, 22 Nov 2020 21:27:00 +0000
Message-ID: <95017.c731849820@nixpkgs.nixlore.dev>
In-Reply-To: <95017@nixpkgs.nixlore.dev>
References: <95017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95017#issuecomment-731849820
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some further observations. I disabled the built-in `pam.nix` module and imported a modified `pam.nix` from local nixpkgs. The local one has the two `pam_cccreds` lines commented out, removing it from the equation. With this setup there's still a lengthy delay on incorrect password (~15s?). 

```
Nov 22 13:13:52 austin-laptop sudo[11088]: pam_unix(sudo:auth): authentication failure; logname= uid=1000 euid=0 tty=/dev/pts/0 ruser=austin rhost=  user=austin
Nov 22 13:14:10 austin-laptop sudo[11088]: pam_krb5(sudo:auth): authentication failure; logname=austin uid=1000 euid=0 tty=/dev/pts/0 ruser=austin rhost=
Nov 22 13:14:40 austin-laptop sudo[11088]: pam_krb5(sudo:auth): authentication failure; logname=austin uid=1000 euid=0 tty=/dev/pts/0 ruser=austin rhost=
Nov 22 13:15:10 austin-laptop sudo[11088]: pam_krb5(sudo:auth): authentication failure; logname=austin uid=1000 euid=0 tty=/dev/pts/0 ruser=austin rhost=
```

With `pam_krb5` out of the way entirely the incorrect password delay is the normal ~2s.
