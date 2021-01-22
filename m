From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 19:51:39 +0000
Message-ID: <110473.c765647371@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-765647371
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed my case with this little patch https://gist.github.com/tfmoraes/583bb66269216768fbe72b4e57cdd221

In my system /etc/resolv.conf is a link:

```
❯ ls -l /etc/resolv.conf                                                                                                          
lrwxrwxrwx 1 root root 23 jan 22 15:06 /etc/resolv.conf -> /etc/static/resolv.conf

❯ ls -l /etc/static/resolv.conf                                                                                                   
lrwxrwxrwx 6 root root 37 dez 31  1969 /etc/static/resolv.conf -> /run/systemd/resolve/stub-resolv.conf
```

And /etc/static is also a link `/nix/store/....-etc/etc`. The problem is this `/nix/store/...-etc/etc` is updated when I update the system. I think it's problem, because after this update (and followed of a nix-collect-garbage) this folder will not exist and will not mounted inside the container.
