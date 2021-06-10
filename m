From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corectrl: init module
Date: Thu, 10 Jun 2021 22:23:56 +0000
Message-ID: <126439.rc649571204@nixpkgs.nixlore.dev>
In-Reply-To: <126439.patch.9f396c9584dd@nixpkgs.nixlore.dev>
References: <126439@nixpkgs.nixlore.dev> <126439.patch.9f396c9584dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126439#discussion_r649571204
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/corectrl.nix b/nixos/modules/hardware/corectrl.nix
> @@ -0,0 +1,62 @@
> [...]
> +        type = types.str;
> +        default = "0xfffd7fff";
> +        example = "0xffffffff";
> +        description = ''
> +          The overdrive bit for amdgpu
> +          Default is 0xfffd7fff as it is less likely to cause flicker issues
> +          Set this to 0xfffd7fff TODO
> +          Set this to 0xffffffff TODO

```suggestion
          Sets the `amdgpu.ppfeaturemask` kernel option.
          In particular, it is used here to set the overdrive bit.
          Default is `0xfffd7fff` as it is less likely to cause flicker issues.
          Setting it to `0xffffffff` enables all features.
```

I think it should suffice for now.
