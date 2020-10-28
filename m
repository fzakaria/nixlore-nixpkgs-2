From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Wed, 28 Oct 2020 16:17:52 +0000
Message-ID: <97682.c718045281@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-718045281
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, indeed, setting the option
```nix
{ # ...
  boot.kernel.sysctl."kernel.unprivileged_userns_clone" = 1;
}
```
solves the issue for me.

Is it supposed to be done this way?
