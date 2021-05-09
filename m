From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38Packages.pika: add missing test input gevent
Date: Sun, 09 May 2021 08:28:58 +0000
Message-ID: <122170.rc628855395@nixpkgs.nixlore.dev>
In-Reply-To: <122170.rc628733825@nixpkgs.nixlore.dev>
References: <122170@nixpkgs.nixlore.dev> <122170.rc628733825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122170#discussion_r628855395
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pika/default.nix b/pkgs/development/python-modules/pika/default.nix
> @@ -16,7 +17,7 @@ buildPythonPackage rec {
>      sha256 = "f023d6ac581086b124190cb3dc81dd581a149d216fa4540ac34f9be1e3970b89";
>    };
>  
> -  checkInputs = [ nose mock twisted tornado ];
> +  checkInputs = [ gevent nose mock twisted tornado ];

Thanks! I enabled tests now, but 1 test fails because of a ConnectionRefusedError.
The problem is, I cannot find any information in the log about which exact test is failing.
The stack trace starts with a wrapper class which doesn't look like an actual test.
I could use some advice here.
