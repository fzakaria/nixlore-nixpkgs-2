From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add no-channel check
Date: Sat, 16 Jan 2021 23:39:33 +0000
Message-ID: <109543.rc559053405@nixpkgs.nixlore.dev>
In-Reply-To: <109543.patch.531273c426c2@nixpkgs.nixlore.dev>
References: <109543@nixpkgs.nixlore.dev> <109543.patch.531273c426c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109543#discussion_r559053405
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/no-channel.yml b/.github/workflows/no-channel.yml
> @@ -0,0 +1,21 @@
> [...]
> +    runs-on: ubuntu-latest
> +    steps:
> +    - run: |
> +        cat <<EOF
> +        The nixos-* and nixpkgs-* branches are pushed to by the channel
> +        release script and should not be merged into directly.
> +
> +        Please target the equivalent release-* branch instead.

```suggestion
        Please target the equivalent release-* branch or master instead.
```

{nixos,nixpkgs}-unstable are built from master, so should probably call that out, too.
