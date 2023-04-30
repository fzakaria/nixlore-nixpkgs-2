From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Sun, 30 Apr 2023 02:41:31 +0000
Message-ID: <229030.rc1181154525@nixpkgs.nixlore.dev>
In-Reply-To: <229030.rc1181149528@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev> <229030.rc1181149528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1181154525
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ulogd.nix b/nixos/tests/ulogd.nix
> @@ -1,9 +1,7 @@
>  import ./make-test-python.nix ({ pkgs, lib, ... }: {
>    name = "ulogd";
>  
> -  meta = with lib; {
> -    maintainers = with maintainers; [ p-h ];
> -  };
> +  meta.maintainers = [ lib.maintainers.p-h ];

It is insane to write

```
meta = with lib; {
  maintainers = with maintainers; [ just-one-person ];
}
```

instead of

```
meta.maintainers = [ lib.maintainers.just-one-person ];
```

Further, these codes are old, and for years no one appeared saying "hey, I wanna help maintaining this module, I will add myself to maintainers list!"

There is no justification to "accomodate the code for future changes".

Effectively nothing is being lost.
