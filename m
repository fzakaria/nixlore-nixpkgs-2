From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 12:48:38 +0000
Message-ID: <244477.c1645531453@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645531453
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry no, we're not in agreement. To reiterate:
> 
> > By using systemd credentials, we expose a specific secret only to the 1 systemd unit that needs it, not the whole acme group. That is the difference!
> 
> This is already true for environmentFile, if its permissions are set correctly. It also inherently solves all three points you've highlighted in your last comment. No suffix check is required because all variables are in a secure file explicitly.

As explained in my previous [comment](https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645229695), the secret is not about the file passed to `environmentFile` but the files referenced by variables suffixed by `_FILE`.

Here is an example:

```shell
[root@mymachine:~]# systemctl cat acme-app1.example.com.service | grep EnvironmentFile
EnvironmentFile=/nix/store/acwyrq7v95fb0j3v4qq1l240zqnry7i0-rfc2136-app1.example.com.conf

[root@mymachine:~]# cat /nix/store/acwyrq7v95fb0j3v4qq1l240zqnry7i0-rfc2136-app1.example.com.conf
RFC2136_NAMESERVER='ns1.example.com'
RFC2136_TSIG_KEY='app1.example.com'
RFC2136_TSIG_ALGORITHM='hmac-sha512'
RFC2136_TSIG_SECRET_FILE='/etc/credstore/acme/tsig-secret-app1.example.com'

[root@mymachine:~]# l /etc/credstore/acme/
total 12K
drwxr-x--- 2 root keys  4 2023-07-21 08:29:25 .
drwxr-xr-x 5 root root  5 2023-07-21 08:29:25 ..
-rw------- 1 root root 88 2023-07-21 08:29:25 tsig-secret-app1.example.com
-rw------- 1 root root 88 2023-07-21 08:29:25 tsig-secret-app2.example.com
```

Notice that `/etc/credstore/acme/tsig-secret-app1.example.com` is `root:root` and `0600` and that lead to a failure of `acme-app1.example.com.service` as it cannot read the file. If I want `acme-app1.example.com.service` to work, then here is what I need:

```shell
[root@mymachine:~]# l /etc/credstore/acme/
total 12K
drwxr-x--- 2 root acme  4 2023-07-21 08:29:25 .
drwxr-xr-x 5 root root  5 2023-07-21 08:29:25 ..
-rw-r----- 1 root acme 88 2023-07-21 08:29:25 tsig-secret-app1.example.com
-rw-r----- 1 root acme 88 2023-07-21 08:29:25 tsig-secret-app2.example.com
```

Are we on same page as to what this PR is trying to solve?

> I do not want us to introduce another option which is loaded with a double duty, custom logic for handling those separate duties, and introduces an insecure path for configuring the certificate renewal credentials.

Neither do I. Again, the origin of my PR was motivated purely for variables suffixed by _FILE. If setting `Environment=` with variable not suffixed by `_FILE` is the issue, I can remove it.
