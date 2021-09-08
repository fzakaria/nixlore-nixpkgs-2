From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: init at 0.14.0
Date: Wed, 08 Sep 2021 19:11:00 +0000
Message-ID: <136806.rc704700143@nixpkgs.nixlore.dev>
In-Reply-To: <136806.rc704654590@nixpkgs.nixlore.dev>
References: <136806@nixpkgs.nixlore.dev> <136806.rc704654590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136806#discussion_r704700143
X-GitHub-Login: cyounkins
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

I find it remarkably confusing the way different editors present newlines: https://stackoverflow.com/questions/16222530/why-do-i-need-vim-in-binary-mode-for-noeol-to-work

Here's what hexdump thinks the end of the file looks like:
```
0000310 7d20 0a3b 0a7d 000a
0000317
```

So is that a NUL and then an LF or a 4-byte encoded LF? I don't know but I don't think it matters.
