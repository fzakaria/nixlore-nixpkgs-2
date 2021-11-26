From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 26 Nov 2021 12:27:27 +0000
Message-ID: <124602.c979943012@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#issuecomment-979943012
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we figured out which users already have passwords by checking `$target/etc/shadow` (if it exists → it's a reinstall of an existing system) and ask for a password if none of the wheel members have one? If the file doesn't exist it's a new installation and asking for the password may be the correct thing even if I'd prefer opting out by configuration.nix. I'm thinking something around
```
You seem to have no user with a password in the wheel group and your root user appears to have no password.
This means you won't be able to gain root permissions on your new system. Please supply the name of a user in
the wheel group username and a new password. Supplying no username will cause no password to be set.
Valid users are: janne, deployment-user, root
Username [root]:
Password:
Password again:
```

I actually dislike the current way where it asks for the root password by default even if you have already set one.
Btw this should probably also handle `security.sudo.wheelNeedsPassword` and `security.sudo.enable`.
