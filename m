From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: init at 0.14.0
Date: Wed, 08 Sep 2021 19:49:09 +0000
Message-ID: <136806.rc704724207@nixpkgs.nixlore.dev>
In-Reply-To: <136806.rc704654590@nixpkgs.nixlore.dev>
References: <136806@nixpkgs.nixlore.dev> <136806.rc704654590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136806#discussion_r704724207
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with lib; {
> +    description = "Efficient Duplicate File Finder and Remover";
> +    homepage = "https://github.com/pkolaczk/fclones";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cyounkins ];
> +  };
> +}
> +

fiddled with `hexdump` with `set binary noeol` for a while, i don't think `hexdump` show trailing newlines as hex numbers

this is without newline
```
0000310 7d20 0a3b 007d
0000315
```

this is with trailing newline
```
0000310 7d20 0a3b 0a7d
0000316
```

this is with an extra newline
```
0000310 7d20 0a3b 0a7d 000a
0000317
```
