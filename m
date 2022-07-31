From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 22:10:56 +0000
Message-ID: <183717.c1200510251@nixpkgs.nixlore.dev>
In-Reply-To: <183717@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#issuecomment-1200510251
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I have added the VM test. But during the test I noticed a problem in PAM, which probably also affects something like the `users.ldap` module:

In the PAM account chain, the first place was:
```account required pam_unix.so```

And now a quote from `man 5 pam.conf`:
>required
>           failure of such a PAM will ultimately lead to the PAM-API returning failure but only after
>           the remaining stacked modules (for this service and type) have been invoked.

--> During account lookup, it is assumed that the user logging in exists locally (in /etc/passwd and /etc/shadow). However, this is not the case with MySQL and also with LDAP, which is why the account lookup will always fail.

I only noticed this now, as when I developed the module I only tested logging in via SSH and apparently the `sshd` only asks the `auth` chain from PAM for authentication and not the `account` chain. However, in the VM test I tested with `login` and this asks both the `auth` chain for authentication and the `account` chain for account status. And as mentioned before, querying the account status via the `account` chain fails if `pam_unix` required is at the top and the account does not exist locally.

Therefore I put in commit [1102423](https://github.com/NixOS/nixpkgs/pull/183717/commits/11024239f16ed0f49efc73524ea30932df3ddf0f) the required `pam_unix.so` under all the sufficient modules, so that they can be asked at all, if the user does not exist locally.

I also strongly suspect that without this fix, LDAP authentication with `users.ldap` via `login` will also currently fail to query the `account` chain.

For completeness here is the description of the account chain from `man 5 pam.conf`:
>account
>           this module type performs non-authentication based account management. It is typically used
>           to restrict/permit access to a service based on the time of day, currently available system
>           resources (maximum number of users) or perhaps the location of the applicant user -- 'root'
>           login only on the console.
