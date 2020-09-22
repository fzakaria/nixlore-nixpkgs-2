From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at <Updating>
Date: Tue, 22 Sep 2020 14:42:08 +0000
Message-ID: <96961.c696767246@nixpkgs.nixlore.dev>
In-Reply-To: <96961@nixpkgs.nixlore.dev>
References: <96961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96961#issuecomment-696767246
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to just update the global node packages, instead of having a 12k application-specific deps file?

484K* :laughing: :

```
$ du -csh pkgs/development/tools/balena-cli
484K
```

It is possible, but [their releases](https://github.com/balena-io/balena-cli/releases) are so frequent, so I'm not sure how to handle this - putting it in the general `nodePackages` set would mean the updates it'll receive will be very infrequent. OTH, I'm not installing this tool imperatively via `npm -g install` because it is compiled.

Maybe we should improve the nodePackages ecosystem so it wouldn't be that hard to get changes into Nixpkgs. IDK.
