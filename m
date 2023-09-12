From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Tue, 12 Sep 2023 23:50:02 +0000
Message-ID: <254801.rc1323764676@nixpkgs.nixlore.dev>
In-Reply-To: <254801.patch.4eff8bc06987@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev> <254801.patch.4eff8bc06987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#discussion_r1323764676
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -321,7 +321,7 @@ rec {
>    # BSDs
>  
>    x86_64-freebsd = {
> -    config = "x86_64-unknown-freebsd13";
> +    config = "x86_64-freebsd13";

gnu-config says this used to be correct and is wrong now

```
	FREEBSD_REL=`echo "$UNAME_RELEASE" | sed -e 's/[-(].*//'`
	GUESS=$UNAME_PROCESSOR-unknown-freebsd$FREEBSD_REL
```

why change?
