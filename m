From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 4.2.0
Date: Fri, 12 Nov 2021 20:41:44 +0000
Message-ID: <141822.c967516286@nixpkgs.nixlore.dev>
In-Reply-To: <141822@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822#issuecomment-967516286
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue with Crater since it stores the path to laravel "storage" in the database.

```
[nix-shell:~]# strings /var/lib/crater/database.sqlite | grep nix
33local_privateSYSTEMlocal"{\"root\":\"\\\/nix\\\/store\\\/64l9q7imbhhvvc4x07n1qmrdvwbwwimq-crater-4.2.0\\\/storage\\\/app\",\"driver\":\"local\"}"2021-10-23 01:53:532021-10-23 01:53:53
'33local_publicSYSTEMlocal"{\"driver\":\"local\",\"root\":\"\\\/nix\\\/store\\\/64l9q7imbhhvvc4x07n1qmrdvwbwwimq-crater-4.2.0\\\/storage\\\/app\\\/public\",\"url\":\"http:\\\/\\\/crater.test\\\/storage\",\"visibility\":\"public\"}"2021-10-23 01:53:532021-10-23 01:53:53
```

This path resolves to `/var/lib/storage`, but sadly it uses the absolute path to the Nix store. I think this is because the PHP function that creates this path is not following symlinks.

This means that changes to the `dataDir` option of the module are not going to work upon a rebuild.

Despite this, I think the module is in a good working state, and it is as good as it is going to get without radically changing the way the program works.

Is it possible that @aanderse could review this?
