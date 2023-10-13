From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Fri, 13 Oct 2023 10:20:43 +0000
Message-ID: <171855.rc1358075909@nixpkgs.nixlore.dev>
In-Reply-To: <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
References: <171855@nixpkgs.nixlore.dev> <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855#discussion_r1358075909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -266,6 +266,15 @@ let
> [...]
> +  settingsToLua = prefix: settings: generators.toKeyValue {
> +      listsAsDuplicateKeys = false;
> +      mkKeyValue = k:
> +        generators.mkKeyValueDefault {
> +          mkValueString = toLua;
> +        } " = " (prefix + k);
> +    }
> +    (filterAttrs (k: v: v != null) settings);

```suggestion
    listsAsDuplicateKeys = false;
    mkKeyValue = k: generators.mkKeyValueDefault {
      mkValueString = toLua;
    } " = " (prefix + k);
  } (filterAttrs (k: v: v != null) settings);
```
according to the contributing guide we are using 2 spaces
