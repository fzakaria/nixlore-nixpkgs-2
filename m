From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Mon, 11 Jan 2021 22:44:03 +0000
Message-ID: <101445.c758271826@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-758271826
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man 

Deleting the `account.json` file did not fix the issue for me.  

Here is the account directory before deleting the file:

```
$ ls -lR /var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a
/var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a:
total 4
drwx------ 3 acme acme 4096 Jan 11 15:46 acme-v02.api.letsencrypt.org

/var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a/acme-v02.api.letsencrypt.org:
total 4
drwx------ 3 acme acme 4096 Jan 11 15:46 domains@redacted

/var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a/acme-v02.api.letsencrypt.org/domains@redacted:
total 8
-rwx------ 1 acme postfix  215 Jan 11 15:46 account.json
drwx------ 2 acme acme    4096 Jan 11 15:46 keys

/var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a/acme-v02.api.letsencrypt.org/domains@redacted/keys:
total 4
-rwx------ 1 acme acme 227 Jan 11 15:46 domains@redacted.key

```

Before deleting the `account.json` file, running the service produced:

```
Jan 11 16:39:50 moriarty systemd[1]: Starting Renew ACME certificate for redacted...
Jan 11 16:39:51 moriarty acme-redacted-start[5092]: 2021/01/11 16:39:51 [INFO] [redacted] acme: Trying renewal with 727 hours rema>
Jan 11 16:39:51 moriarty acme-redacted-start[5092]: 2021/01/11 16:39:51 [INFO] [redacted] acme: Obtaining bundled SAN certificate
Jan 11 16:39:51 moriarty acme-redacted-start[5092]: 2021/01/11 16:39:51 acme: error: 400 :: POST :: https://acme-v02.api.letsencrypt.org>
```

After deleting the file and running the service again:

```
Jan 11 22:36:52 moriarty systemd[1]: Starting Renew ACME certificate for redacted...
Jan 11 22:36:53 moriarty acme-redacted-start[13450]: 2021/01/11 22:36:53 Account domains@redacted is not registered. Use 'run' to regis>
Jan 11 22:36:53 moriarty systemd[1]: acme-redacted.service: Main process exited, code=exited, status=1/FAILURE
```
