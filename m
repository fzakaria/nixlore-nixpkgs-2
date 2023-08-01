From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/image: write `systemd-repart` output to `$out/repart-output.json`
Date: Tue, 01 Aug 2023 18:21:31 +0000
Message-ID: <246603.rc1280993814@nixpkgs.nixlore.dev>
In-Reply-To: <246603.patch.7f70abf80ce0@nixpkgs.nixlore.dev>
References: <246603@nixpkgs.nixlore.dev> <246603.patch.7f70abf80ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246603#discussion_r1280993814
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -195,7 +195,9 @@ in
>            --seed="${cfg.seed}" \
>            --definitions="$amendedRepartDefinitions" \
>            --split="${lib.boolToString cfg.split}" \
> -          image.raw
> +          --json=pretty \
> +          image.raw \
> +          >> output.json

```suggestion
          | tee repart-output.json
```
I'ts nice if we still see the output when building. We should also more specifically identify where the output comes from.
