From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 14.0.2 -> 15.0.1
Date: Fri, 25 Dec 2020 10:36:28 +0000
Message-ID: <107547.c751229771@nixpkgs.nixlore.dev>
In-Reply-To: <107547@nixpkgs.nixlore.dev>
References: <107547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107547#issuecomment-751229771
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 There are 282 packages that will get affected by this:

```
curl --silent https://gist.githubusercontent.com/GrahamcOfBorg/01e59afc3364e0b5a5add261f9a92a52/raw/e48220f36edf6cfa96080ddd954debe17228fc74/Changed%2520Paths | awk '{print $2}' | sort -u | wc -l
```

Unfortunately, this kind of major version updates require a lot of manual testings, especially for jdk, see https://github.com/NixOS/nixpkgs/pull/89731 . Ideally, we should test each package individually and make sure it launches in runtime, but it's probably a lot of work.. Testing 10% percent of these packages will be persuasive and should help this PR get accepted.
