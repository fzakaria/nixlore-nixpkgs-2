From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Sat, 23 Jan 2021 06:43:08 +0000
Message-ID: <107495.c765878379@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-765878379
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![image](https://user-images.githubusercontent.com/191825/105383874-e02a4c80-5c11-11eb-9aa9-488aa78344de.png)

To narrow the problem down. Does the issue also appear if you do?

```
nix-shell --pure -p zoom-us --run zoom-us
```

In a pure nix-shell you won't be able to do SSL unless you also unset `SSL_CERT_FILE` and `NIX_SSL_CERT_FILE`: https://github.com/nix-community/nix-direnv/blob/dff7b0bfe9028378dfbe4043c328418d5242b92e/direnvrc#L31
