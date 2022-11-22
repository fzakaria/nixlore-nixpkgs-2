From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Tue, 22 Nov 2022 16:40:58 +0000
Message-ID: <201798.c1323959255@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1323959255
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm personally worried that if this is merged without it working people might think it's a bug and not intended - especially when the web interface is such a large selling point for Sapling

I agree that it may seem like an unintentional bug. FWIW, if we can't fix `sl web` directly right now, it's probably worth just writing a wrapper script that intercepts the `web` argument to `sl` and then throws an error that is more informative, i.e. maybe something like

```
$ sl web
ERROR: The Sapling Web UI is currently not supported by the Nix package.
Please see the following URL for more information: https://github.com/nixos/nixpkgs/issue/12345678910
```

We can just file a bug separately for that last part.
