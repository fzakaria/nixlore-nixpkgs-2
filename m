From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: Unbale to start service due to "permission denied"
Date: Mon, 13 Jun 2022 21:18:54 +0000
Message-ID: <175967.c1154449793@nixpkgs.nixlore.dev>
In-Reply-To: <175967@nixpkgs.nixlore.dev>
References: <175967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175967#issuecomment-1154449793
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digged a little bit deeper: The error is thrown by the pre-start script. It seems that my installation is missing the `secret_key` which causes some gitea command to generate it and write it into `app.ini`. Which fails as the file is set to non writable by the pre-start script.

```
[root@nixos:/var/lib/gitea/custom/conf]# ls -l
total 16
-r--r----- 1 gitea gitea 947 Jun 13 22:48 app.ini
-rw-r----- 1 gitea gitea 105 Jan 18  2021 internal_token
-rw-r----- 1 gitea gitea   0 Aug  8  2020 lfs_jwt_secret
-rw-r----- 1 gitea gitea  43 Jan 18  2021 oauth2_jwt_secret
-rw-r----- 1 gitea gitea   0 Aug  8  2020 secret_key
```
