From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Wed, 05 May 2021 19:30:20 +0000
Message-ID: <121714.c832952108@nixpkgs.nixlore.dev>
In-Reply-To: <121714@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#issuecomment-832952108
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it's building and running, good. It needs a minimal configuration file to work, try putting this into /etc/tnat64.conf
```
nat64_prefix = 64:ff9b::
```
If you don't want to touch /etc, you can use the `TNAT64_CONF_FILE` variable to change the path.
To check if the hooks are working try running the program with `strace -e socket nc 127.0.0.1 1234`. If it worked it should print something like
```
socket(AF_INET6, SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
```

Note: it's important the program you're running (netcat) is built using the same version of libc as of tnat64. To test I did `nix-build -A netcat` and used `result-nc/bin/nc`.
