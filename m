From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/redmine mercurial integration is broken
Date: Sat, 08 Aug 2020 17:47:30 +0000
Message-ID: <94949.c670955397@nixpkgs.nixlore.dev>
In-Reply-To: <94949@nixpkgs.nixlore.dev>
References: <94949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94949#issuecomment-670955397
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what I can give in terms of config.
In order to reproduce you basically do the same as you would with git:
```
mkdir repo
cd repo/
hg init
touch testfile
hg add testfile
hg commit -m"Added testfile"
```
And then add it as a repository in the redmine project config, like so:
![redmine](https://user-images.githubusercontent.com/1751956/89716494-f4003000-d99c-11ea-8dac-64221f113f4f.png)
**EDIT:** Not sure if the path should or shoudn't include the `.hg` at the end, but I didn't get it to work either way.

If you then click on the repo link "hg", or on "repository" tab of the project you get:
![404](https://user-images.githubusercontent.com/1751956/89716576-a637f780-d99d-11ea-9998-c8646b159b30.png)

I then checked what the error log was with: ```journalctl -u redmine```

The following archive has the ```/var/lib/redmine``` state directory + also the repo directory as described above + redmine_mysql.db , a database dump of the redmine mysql database (login: admin, password: testtest)
[redmine.tar.gz](https://github.com/NixOS/nixpkgs/files/5045920/redmine.tar.gz)

To be honest I'm not sure if this can be solved in NixOS at all. We might just have to wait until compatibility with python3 is improved upstream.
