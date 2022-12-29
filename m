From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Acme renew shouldn't run if nginx failed to start.
Date: Thu, 29 Dec 2022 07:21:54 +0000
Message-ID: <208200.c1367120962@nixpkgs.nixlore.dev>
In-Reply-To: <208200@nixpkgs.nixlore.dev>
References: <208200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208200#issuecomment-1367120962
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the

```
proxy_http_version 1.1;
```
caused nginx to fail to start about 7 different "switches" ago, and the server was never running.

Nginx should validate it's configuration at "build" time, not unit start time, if your configuration is broken it shouldn't compile, not trigger downstream issues!

cc @thoughtpolice @raskin @fpletz @globin @ajs124
