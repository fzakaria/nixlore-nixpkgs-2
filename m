From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Sun, 06 Aug 2023 10:47:47 +0000
Message-ID: <234287.rc1285194501@nixpkgs.nixlore.dev>
In-Reply-To: <234287.rc1278628827@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.rc1278628827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1285194501
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,274 @@
> [...]
> +          };
> +        }
> +      '';
> +      description = lib.mdDoc ''
> +        Privatebin configuration as outlined in
> +        <https://github.com/PrivateBin/PrivateBin/wiki/Configuration>.
> +
> +        Available sections are `[main]`, `[expire]`, `[expire_options]`,

Thanks for catching this. Looking at the `toINI` implementation, I am not sure if having ordering by using lists would be possible.
Even with `lib.mkOrder` we'd basically need to re-implement the toINI function[^1].

I think this would at least warrant a discussion in upstream PrivateBin (aka. see if we could leave the ordering to PB). But for the time being we could strip out the `expire_options`, either have it as a list OR manually sort it by expiry time (and move 0 to the end) and then manually perform the INI conversion.

I'd personally prefer the later option (always sorting by the stated time) since the configuration scheme is the same as it's for upstream.

[^1]: The conversion from the attrset into individual lines (aka. the list where we need to look out for ordering) is done in the `toKeyValue` function, which can't be overwritten. See [`generators.nix:129`](https://github.com/NixOS/nixpkgs/blob/b154d4de029bc947300f95f802246b533b6c83a1/lib/generators.nix#L129)
