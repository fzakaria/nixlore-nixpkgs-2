From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mswatch: init at unstable-2018-11-21
Date: Fri, 30 Jun 2023 16:18:02 +0000
Message-ID: <239140.rc1248056140@nixpkgs.nixlore.dev>
In-Reply-To: <239140.rc1248040673@nixpkgs.nixlore.dev>
References: <239140@nixpkgs.nixlore.dev> <239140.rc1248040673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239140#discussion_r1248056140
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mswatch/default.nix b/pkgs/applications/networking/mailreaders/mswatch/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "mswatch";
> +  # Stable release won't compile successfully
> +  version = "unstable-2018-11-21";
> +
> +  src = fetchzip {
> +    url = "https://sourceforge.net/code-snapshots/svn/m/ms/mswatch/code/mswatch-code-r369-trunk.zip";
> +    hash = "sha256-czwwhchTizfgVmeknQGLijYgaFSP/45pD2yhDKj5BKw=";
> +  };

> This link is only valid for a very short time. sourceforge removes this snapshot again.
> 
> After which someone needs to manually re-trigger and re-generate that snapshot via the "Download Snapshot" link at [sourceforge.net/p/mswatch/code/369/tree](https://sourceforge.net/p/mswatch/code/369/tree/)
> 
> Which means, this is not suitable for nixpkgs.

Are you sure about that? I ran:

```
git grep sourceforge $(git grep -l unstable)
```

And I saw more packages that use similar URLs... Also, now - more then a week after the link was generated, it still works for me.
