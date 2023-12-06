From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 06 Dec 2023 11:45:39 +0000
Message-ID: <243169.rc1417156425@nixpkgs.nixlore.dev>
In-Reply-To: <243169.r1767350722@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.r1767350722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1417156425
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5.nix b/nixos/modules/security/krb5.nix
> @@ -0,0 +1,153 @@
> [...]
> +      then "true"
> +      else if atom == false
> +      then "false"
> +      else if isInt atom
> +      then toString atom
> +      else if isString atom
> +      then atom
> +      else throw "unreachable";

We can probably assume the type by now, and rather let `toString` die on weird inputs. `toString` on a string is a no-op. (might need changes to lib inherits)

```suggestion
    v = if isBool atom then boolToString atom else toString atom;
```
