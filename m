From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webssh: init at 1.5.3
Date: Tue, 18 May 2021 12:16:39 +0000
Message-ID: <122559.rc634319972@nixpkgs.nixlore.dev>
In-Reply-To: <122559.rc634317081@nixpkgs.nixlore.dev>
References: <122559@nixpkgs.nixlore.dev> <122559.rc634317081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122559#discussion_r634319972
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8647,6 +8647,8 @@ in {
>  
>    websockify = callPackage ../development/python-modules/websockify { };
>  
> +  webssh = disabledIf (!isPy3k) (callPackage ../development/python-modules/webssh { });

Isn't it that Python 2 only packages are in a separate file? With this change, I no longer get the following output:

```shell-session
$ nix build -f default.nix pythonPackages.webssh
error: webssh not supported for interpreter python2.7
```

But instead:

```shell-session
$ nix build -f default.nix pythonPackages.webssh
error: builder for '/nix/store/g9d25vi8rl1xbyrnzndh45v77jpyic8a-python2.7-webssh-1.5.3.drv' failed with exit code 1;
       last 10 log lines:
       > DEBUG:paramiko.transport:EOF in transport thread
       > DEBUG:paramiko.transport:EOF in transport thread
       > DEBUG:paramiko.transport:EOF in transport thread
       > DEBUG:paramiko.transport:EOF in transport thread
       > DEBUG:paramiko.transport:EOF in transport thread
       > DEBUG:paramiko.transport:EOF in transport thread
       > DEBUG:paramiko.transport:EOF in transport thread
       > *** No channel.
       > DEBUG:paramiko.transport:EOF in transport thread
       > DEBUG:paramiko.transport:EOF in transport thread
       For full logs, run 'nix log /nix/store/g9d25vi8rl1xbyrnzndh45v77jpyic8a-python2.7-webssh-1.5.3.drv'
```
