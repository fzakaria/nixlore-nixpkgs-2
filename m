From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Sun, 20 Jun 2021 13:26:03 +0000
Message-ID: <126777.rc654935721@nixpkgs.nixlore.dev>
In-Reply-To: <126777.rc652794140@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev> <126777.rc652794140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#discussion_r654935721
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -59,5 +59,19 @@ in
> [...]
> +      else mkDefault 8192; # instead of 128
> +
> +    # Dynamic since kernel v5.11
> +    # https://github.com/torvalds/linux/commit/92890123749bafc317bbfacbe0a62ce08d78efb7
> +    boot.kernel.sysctl."fs.inotify.max_user_watches" =
> +      mkIf
> +        (config.boot.kernelPackages.kernel.kernelAtLeast "5.11")
> +        (mkDefault 1048576); # instead of 8192

I'm getting completely lost, sry for that.

> kernelOlder v is not kernelVersion <= v, but kernelVersion < v which is what you seem to want to call kernelYounger?

Doe you mean `kernelOlder` is _actually_ `kernelYounger` and just horribly named? `kernelOlder` would be `kernelVersion > v` not `kernelVersion >= v`. And herein lies the problem:

---

- `[5.11 - <infinity>` - no defaults
- `-<infinity> - 5.11[` - defaults

If `kernelAtLeast 5.11` _is_ `[5.11 - <infinity>`, then the negation of that is everything else. That everything else is where we want to apply the defaults. (Yes it's 5.11).

Since we don't have a _reliable_ datapoint one inifinitly small unit below 5.11 (currently it's 5.10, but what does that mean?), We can't make sensible use of `kernelOlder`. We would have to include a _guess_ ("5.10"). But that remains a _guess_.

I don't want to introduce that type of contextual knowledge, here. It's a sleeping bug.

And `kernelOlder 5.11` would be `]5.11 - <infinity>` which is definitly wrong.
