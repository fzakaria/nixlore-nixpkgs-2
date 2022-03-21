From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpwquality: 1.4.2 -> 1.4.4
Date: Mon, 21 Mar 2022 09:36:53 +0000
Message-ID: <161652.rc830905742@nixpkgs.nixlore.dev>
In-Reply-To: <161652.rc830886798@nixpkgs.nixlore.dev>
References: <161652@nixpkgs.nixlore.dev> <161652.rc830886798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161652#discussion_r830905742
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpwquality/default.nix b/pkgs/development/libraries/libpwquality/default.nix
> @@ -1,36 +1,47 @@
> [...]
> +      passwords with good pronounceability. The library supports reading and
> +      parsing of a configuration file.
> +
> +      In the package there are also very simple utilities that use the library
> +      function and PAM module that can be used instead of pam_cracklib. The
> +      module supports all the options of pam_cracklib.
> +    '';
> +    license = licenses.gpl2Plus;

There's a lot of packages with `/* or */`

```
λ rg "/\* (or|OR) \*/" . | wc -l
106
```

In this case they're both free. If someone is against GPL or BSD3 they can look at the file and make their decision rather than just getting 1 piece of info.

In the case that something is free or unfree (without support for OR) I'd like to at least know something is licensed unfree and then I can review if it's just optional, or I need to avoid certain files and features, or whatever the conditions are and then either ignore or add an overlay. Typically with free and unfree splits we have an overridable argument that can toggle that feature

Until there's native support for conditionals I much prefer it this way
