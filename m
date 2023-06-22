From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Thu, 22 Jun 2023 22:33:55 +0000
Message-ID: <216003.rc1239090076@nixpkgs.nixlore.dev>
In-Reply-To: <216003.patch.22c78c53de3e@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.patch.22c78c53de3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1239090076
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      would allow you to use a single keyboard and mouse to control multiple computers by
> +      physically turning a dial on the box to switch the machine you're controlling at any
> +      given moment. Input Leap does this in software, allowing you to tell it which machine
> +      to control by moving your mouse to the edge of the screen, or by using a keypress
> +      to switch focus to a different system.
> +    '';
> +    homepage = "https://github.com/input-leap/input-leap";
> +    downloadPage = "https://github.com/input-leap/input-leap/wiki";

`meta.downloadPage` is optional and mostly unneeded.
It is more useful with custom update scripts, when (say) the software uses a homepage for the software but other for releases.

That being said, I looked at the page.

1. There is no link for downloads;
2. A promise of a future link is not sufficient to qualify as downloadPage, [as explained by our documentation](https://nixos.org/manual/nixpkgs/stable/#var-meta-downloadPage):

> The page where a link to the current version **can be found**

3. The (promise of that) download page is for binary packages. Given that input-leap can be built from sources, such download links are not needed.

```suggestion
```
