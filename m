From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 10 Sep 2023 17:09:59 +0000
Message-ID: <242084.rc1320823502@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1320823502
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -213,9 +213,45 @@ in
> [...]
> +        type = types.nullOr types.str;
> +        default = "01:30:00";
> +        description = lib.mdDoc ''
> +          Configured when to run the exporter.
> +          (DayOfWeek Year-Month-Day Hour:Minute:Second).
> +
> +          Set this to `null` to disable the timer and trigger the
> +          `paperless-exporter` service yourself.

Very thoughtful to include that.

Nit:

```suggestion
          `null`disables the timer; allowing you to trigger the
          `paperless-exporter` service through other means.
```
