From: "fluffynukeit" <fluffynukeit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock pam authentication is broken on non-NixOS; pam.d file isn't respected
Date: Thu, 31 Mar 2022 15:55:31 +0000
Message-ID: <128523.c1084778800@nixpkgs.nixlore.dev>
In-Reply-To: <128523@nixpkgs.nixlore.dev>
References: <128523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128523#issuecomment-1084778800
X-GitHub-Login: fluffynukeit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm having problems with pam on non-NixOs also.  I'm hoping someone can help because I am getting Error 6 Permission denied.  Basic pamtester works fine with the debian package, but in nix-shell it does not even prompt me for my password:
```

zei@mds:~$ pamtester -v auth daustin authenticate
pamtester: invoking pam_start(auth, daustin, ...)
pamtester: performing operation - authenticate
Password: 
pamtester: successfully authenticated
zei@mds:~$ nix-shell -p pamtester

[nix-shell:~]$ pamtester -v auth daustin authenticate
pamtester: invoking pam_start(auth, daustin, ...)
pamtester: performing operation - authenticate
pamtester: Permission denied

```

I am new to PAM so I am unsure what could be wrong.  My end goal is to use nix jupyterhub with the PAM Authenticator module.  This module uses pkgs.linux-pam behind the scenes as I am running Linux.  The PAM authenticator module always fails with Permission Denied, but the minimal example above demonstrates the issue without jupyter or python at all.
