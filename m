From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Thu, 12 Jan 2023 22:43:49 +0000
Message-ID: <209099.rc1068741730@nixpkgs.nixlore.dev>
In-Reply-To: <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1068741730
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +          else i + 1
> +        ) 0 paths;
> +
> +        # The trigger should never evaluate, but if it does for some reason
> +        # we'll still throw a good error. abort so it's not `tryEval`-catchable
> +        fallbackAbort = abort "lib.path.subpath.join: This should never happen and indicates a bug! Some passed element was detected as invalid but we couldn't find it!";
> +
> +        # Evaluate the trigger first, if that succeeds evaluate the fallback abort

```suggestion
        # Evaluate the error first, fallback in the cursed case it succeeds.
```

It's a weird description of something so simple. I don't know if that comment is even of any help... Maybe we can skip it.

```suggestion
```
