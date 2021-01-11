From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Mon, 11 Jan 2021 22:48:19 +0000
Message-ID: <107769.c758273459@nixpkgs.nixlore.dev>
In-Reply-To: <107769@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-758273459
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man 

On the server with multiple certificates, trying to run a single renewal fails with the "account not registered error".  This is what the account directory looks like for that service:

```
$ sudo ls -lR /var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a
/var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a:
total 4
drwx------ 3 acme wwwrun 4096 Jan 11 15:46 acme-v02.api.letsencrypt.org

/var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a/acme-v02.api.letsencrypt.org:
total 4
drwx------ 3 acme wwwrun 4096 Jan 11 15:46 domains@redacted

/var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a/acme-v02.api.letsencrypt.org/domains@redacted:
total 4
drwx------ 2 acme wwwrun 4096 Jan 11 15:46 keys

/var/lib/acme/.lego/accounts/976a0a17bb6f6b07707a/acme-v02.api.letsencrypt.org/domains@redacted/keys:
total 4
-rw-r----- 1 acme wwwrun 227 Jan 11 15:46 domains@redacted.key
```
