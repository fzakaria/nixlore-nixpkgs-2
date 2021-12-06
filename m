From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Mon, 06 Dec 2021 13:38:47 +0000
Message-ID: <140860.c986785922@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-986785922
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>You could try to check the process tree (run htop and press t) to see how nautilus is launched.

it starts as a child process of systemd

```
❯❯❯❯ pidof nautilus                                                                                                                         
110047
❯❯❯❯ ps -o ppid= 110047                                                                                                                     
   3047
❯❯❯❯ ps auxf | grep 3047                                                                                                                    
taras       3047  0.0  0.0  16568 10212 ?        Ss   Dec05   0:00 /run/current-system/systemd/lib/systemd/systemd --user --deserialize 23
taras     110584  0.0  0.0   9728  6080 pts/5    S+   14:40   0:00  |   |   \_ rg 3047
taras       7746  0.0  0.0 230472  8320 pts/6    Ss   Dec05   0:00  |   \_ -zsh
❯❯❯❯ ps auxf | grep nautil                                                                                                                                                                                                                                                                                                     
taras     110696  0.0  0.0   9468  6016 pts/5    S+   14:41   0:00  |   |   \_ rg nautil
taras     110047  0.3  0.0 945500 77948 ?        Sl   14:37   0:00  \_ /nix/store/9pkcslck7sdydqpph14mccj3hb23j6id-nautilus-41.1/bin/nautilus --gapplication-service
```
