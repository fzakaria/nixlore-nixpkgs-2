From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 31 Oct 2023 12:10:22 +0000
Message-ID: <257100.rc1377489314@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1376768427@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1376768427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1377489314
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/__flake-version-info.nix b/lib/__flake-version-info.nix
> @@ -0,0 +1,17 @@
> [...]
> +self: # from the flake
> +
> +finalLib: prevLib: # lib overlay
> +
> +{
> +  trivial = prevLib.trivial // {
> +    versionSuffix =
> +      ".${finalLib.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";

> This feels very arbitrary, but I guess it was done that way before

@infinisil Correct, this is precisely the format everybody had when using `nixpkgs.lib.nixosSystem`.

It's not entirely unspecified or arbitrary though. This is the format you also get when using a channel tarball to build your system:

```
$ pwd                               
/nix/var/nix/profiles/per-user/root/channels/nixos
$ cat .version-suffix 
.20231011.97d028b
$ nix-instantiate --eval -A lib.trivial.versionSuffix 
".20231011.97d028b"
```

Only when importing the nixpkgs flake as path rather than as git input, you'll get something else, i.e. `YYYYMMDD.dirty`. I'd argue that `YYYYMMDD.dirty` is still better than `pre-git` though since you get a little more information at least (what we can't implement with lib.trivial and channel tarballs I think). However we can switch back to `pre-git` here if you prefer that (while I prefer the former option, I don't have a strong opinion though because you should only encounter that when testing something with a local checkout).

I'll update the documentation accordingly as soon as we've agreed on everything else.

> we might as well promise not to change it

@roberth fwiw Hyrum's law should already apply already since the format was/is used by `nixpkgs.lib.nixosSystem`.
