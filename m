From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Wed, 24 Nov 2021 13:24:39 +0000
Message-ID: <147206.rc756071042@nixpkgs.nixlore.dev>
In-Reply-To: <147206.patch.b8b238c1f646@nixpkgs.nixlore.dev>
References: <147206@nixpkgs.nixlore.dev> <147206.patch.b8b238c1f646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147206#discussion_r756071042
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lms.nix b/nixos/modules/services/misc/lms.nix
> @@ -0,0 +1,234 @@
> [...]
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "lms";
> +      description = ''
> +        User account under which LMS runs. You have to create the user
> +        yourself if you specify a different user from the default.
> +      '';

```suggestion
      description = ''
        User account under which LMS runs. If left as the default value this user will automatically be created on system activation, otherwise the sysadmin is responsible for ensuring the user exists before the lms service starts.
      '';
```
