From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disk Quotas
Date: Mon, 31 Jan 2022 23:09:21 +0000
Message-ID: <157603.c1026301750@nixpkgs.nixlore.dev>
In-Reply-To: <157603@nixpkgs.nixlore.dev>
References: <157603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157603#issuecomment-1026301750
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my idea:

We can add two more options to the `fileSystems.<name>` option.
One for user quotas and one for group quotas.
```
fileSystem.<name>.usrquota
fileSystem.<name>.grpquota
```
These would add the respective option to the fstab file, as well as make sure that `quotaon` is run.
The details for the quota configuration could be specified inside these options as well.
