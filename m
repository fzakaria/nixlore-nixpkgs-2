From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Fri, 06 Jan 2023 04:43:35 +0000
Message-ID: <209063.rc1063092408@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062977802@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062977802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063092408
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -284,21 +282,63 @@ in
> [...]
> +        patchelf perl texinfo xz;
> +
> +      ${localSystem.libc} = getLibc prevStage;
> +
> +      gcc-unwrapped =
> +        let makeStaticLibrariesAndMark = pkg:
> +              lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
> +                .overrideAttrs (a: { pname = "${a.pname}-stage2"; });

> Using uniq -c here is misleading.

No, `uniq -c` removes identical duplicate store paths when target of an arrow is the same store path with multiple inputs. Store hash is removed after the `uniq`. It should tell the correct numbers of rebuilds (maybe slightly outdated as I added extra `xz` rebuild since).

> two more rebuilds of gcc (only one expected -- update the PR title?)

No, I still think it introduces one extra `gcc` build. Building it twice is not very trivial from standpoint of used references. You can check which exact stdenv triggers the builds to make sure:

```
$ nix-store --query --graph $(nix-instantiate -A stdenv) |& grep -P 'stdenv.* -> .*gcc-11'

"3bxxwn8hbz725i081fqlylqljyp5pk8m-bootstrap-stage4-stdenv-linux.drv" -> "1ikpv8jbf5z18hp0gkiw27234ifvgmbk-gcc-11.3.0.drv" [color = "red"];
"xck2dhlvi35c0lnc762z57sh1lv22n2d-bootstrap-stage2-stdenv-linux.drv" -> "imhrq50yi7mkx4wgbv6sifjyhbi1yymn-gcc-11.3.0.drv" [color = "red"];
```

Tl;DR: one in stage2 (new addition) and one in stage4 (pre-existing one).

Or you can look up `gcc` nodes in slightly filtered `.svg` file to ease visual inspection:

```
$ nix-store --query --graph $(nix-instantiate -A stdenv) |
    grep -vP '[.](sh|tar|bash|patch|c|diff)|bash52-0|wrapper|hook|expand-response-params' |
    dot -Tsvg > /tmp/a.svg; firefox /tmp/a.svg
```

I still claim we have only 2 `gcc` builds here: https://trofi.github.io/posts.data/275-nixpkgs-bootstrap-deep-dive/08-nixpkgs-bootstrap-tree.svg.
