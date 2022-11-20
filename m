From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NGINX packages internal overrides are impossible
Date: Sun, 20 Nov 2022 14:25:52 +0000
Message-ID: <201820.c1321146805@nixpkgs.nixlore.dev>
In-Reply-To: <201820@nixpkgs.nixlore.dev>
References: <201820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201820#issuecomment-1321146805
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.nginxQuic.override { configureFlags = [ ... ]; } won't work.`

```
pkgs.nginx.overrideAttrs (old: {
  configureFlags = old.configureFlags ++ [ …];
})
```
seems to work just fine.

Although this whole situation is in fact non-ideal.
