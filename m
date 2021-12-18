From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.teleport: 7.3.0 -> 8.0.6
Date: Sat, 18 Dec 2021 12:47:52 +0000
Message-ID: <150964.c997197902@nixpkgs.nixlore.dev>
In-Reply-To: <150964@nixpkgs.nixlore.dev>
References: <150964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150964#issuecomment-997197902
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked deeply at this but it looks like it's simply failing at

```
mkdir /var/empty/.tsh: permission denied
```

My normal fix for this would be setting `$HOME` to something writable, but it looks like we already do that. It's possible it's digging our users "real" home out of `/etc/passwd` as the openssh test suite does, which required a bit of `libredirect` trickery...
