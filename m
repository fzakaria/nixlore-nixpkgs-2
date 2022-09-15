From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use originalSrc for nixpkgs-update bot
Date: Thu, 15 Sep 2022 17:05:16 +0000
Message-ID: <191354.rc972236260@nixpkgs.nixlore.dev>
In-Reply-To: <191354.rc972230657@nixpkgs.nixlore.dev>
References: <191354@nixpkgs.nixlore.dev> <191354.rc972230657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191354#discussion_r972236260
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -185,6 +185,15 @@ rec {
> [...]
> +        update bot wants to find outputHash of the src but
> +        we use inner derivation as the src. (update bot is
> +        looking at outer.src.outputHash and the value is at
> +        outer.src.src.outputHash). Abusing passthru to tell
> +        a white lie about our src (claiming our src is
> +        inner.src).
> +        */
> +        src = unresholved.src;

I haven't done a broad census, but mpv doesn't, AFAICT:

```console
$ nix eval -f . --raw pkgs.mpv.src.drvAttrs.outputHash
error: attribute 'src' in selection path 'pkgs.mpv.src.drvAttrs.outputHash' not found
```
