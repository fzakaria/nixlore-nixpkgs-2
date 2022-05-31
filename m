From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php drops mysqli plugin after several httpd reloads
Date: Tue, 31 May 2022 19:11:41 +0000
Message-ID: <175630.c1142545015@nixpkgs.nixlore.dev>
In-Reply-To: <175630@nixpkgs.nixlore.dev>
References: <175630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175630#issuecomment-1142545015
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Have you tried to use PHP NTS instead of ZTS ?

```nix
(php.override {apxs2support=false; ztsSupport=false;})buildEnv(...)
```

Maybe it is a bug in PHP8 that has been fixed in 8.1 ?

https://php.watch/versions/8.1
