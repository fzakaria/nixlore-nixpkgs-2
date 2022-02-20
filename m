From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 20 Feb 2022 16:24:55 +0000
Message-ID: <152141.r888056727@nixpkgs.nixlore.dev>
In-Reply-To: <152141@nixpkgs.nixlore.dev>
References: <152141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152141#pullrequestreview-888056727
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The MySQL test seems to be having some issues - even though it succeeds:

```
nextcloud: must succeed: curl -sSf http://nextcloud/login
nextcloud # [   17.332546] nginx[866]: 2022/02/20 16:23:45 [error] 866#866: *1 FastCGI sent in stderr: "PHP message: PHP Warning:  Undefined array key "CREDENTIALS_DIRECTORY" in /nix/store/yzhadqgd4qhvxxkqw6sqy2pfmfc1l10y-nextcloud-config.php on line 3" while reading response header from upstream, client: ::1, server: nextcloud, request: "GET /login HTTP/1.1", upstream: "fastcgi://unix:/run/phpfpm/nextcloud.sock:", host: "nextcloud"
```

Also, `nextcloud-occ` doesn't seem to know about `CREDENTIALS_DIRECTORY` as well, correct?
