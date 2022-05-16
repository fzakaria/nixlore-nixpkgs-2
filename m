From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 16 May 2022 11:35:39 +0000
Message-ID: <161098.rc873620145@nixpkgs.nixlore.dev>
In-Reply-To: <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r873620145
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -217,6 +251,7 @@ let
>      downloadPage = str;
>      changelog = either (listOf str) str;
>      license = either (listOf lib.types.attrs) (either lib.types.attrs str);
> +    sourceProvenance = either (listOf lib.types.attrs) (either lib.types.attrs str);

```suggestion
    sourceProvenance = either (listOf lib.types.attrs) lib.types.attrs;
```

Do we necessarily want to include the `str` option?

I am assuming this is only here for analogy with the `license` option, as the documentation already states that it should be an attribute set.

I am conjecturing that allowing `str` in licenses is only for a historical reason (although I do not know and have not checked!).

When allowing `str` outside of lists, why not allow it inside of lists as well?

If we opt to allow `str` outside of lists, we have to update the implementation, because building this configuration currently succeeds, incorrectly:

```nix
# google-chome/default.nix
{
  # ...
  sourceProvenance = "binaryNativeCode";
}
```

```nix
# configuration.nix
{
  environment.systemPackages = [ pkgs.google-chrome ];
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowNonSource = false;
}
```

I have reviewed the remainder of the code assuming that we forbid `str` `sourceTypes`.
