From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.41.v20210516 -> 9.4.43.v20210629
Date: Mon, 23 Aug 2021 15:01:25 +0000
Message-ID: <132287.r736233478@nixpkgs.nixlore.dev>
In-Reply-To: <132287@nixpkgs.nixlore.dev>
References: <132287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132287#pullrequestreview-736233478
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa I was trying to run a server but it was failing with jetty from nixpkgs but was working fine when I downloaded the zip file from https://www.eclipse.org/jetty/download.php. So I suspected jetty from nixpkgs might be broken and changing this in the `installPhase` did fix it
```diff
- mv etc lib modules start.ini start.jar $out
+ mv bin etc lib modules start.ini start.jar $out
```
