From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sd-card: add armv7l rpi4 support, add extraRpiFirmwareConfig option
Date: Sat, 07 Aug 2021 14:52:23 +0000
Message-ID: <132677.rc684641969@nixpkgs.nixlore.dev>
In-Reply-To: <132677.rc683928341@nixpkgs.nixlore.dev>
References: <132677@nixpkgs.nixlore.dev> <132677.rc683928341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132677#discussion_r684641969
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -150,6 +150,15 @@ in
> [...]
> +    extraRpiFirmwareConfig = mkOption {
> +      type = types.lines;
> +      default = "";
> +      description = ''
> +        Extra options that will be appended to the <literal>/boot/firmware/config.txt</literal> file.
> +        For possible values, see: https://www.raspberrypi.org/documentation/configuration/config-txt/
> +      '';
> +    };

I see, so honoring RFC42 might get slightly more involved, but neither unreasonably so as to have reasons to discard it.

https://github.com/NixOS/nixpkgs/blob/master/lib/generators.nix#L149

So `toGitINI` in there is an example how value generation can be customized relatively easily.

Since the arguments in RFC42 are quite strong and unambiguous, I think you surely might forgive me for seeking ways to comply, even at the burden of a little extra mile. :smile:

---

If you don't have time/energy for that, maybe we should leave out the extra config part so that somebody else is not deterred from implementing it in a RFC42 conform manner later?

PS: in case of controversy, I'd be also fine with some of the other reviewers overriding this opinion. :+1:
