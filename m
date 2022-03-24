From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lfimg: init at 87b1f6b
Date: Thu, 24 Mar 2022 15:10:59 +0000
Message-ID: <165544.rc834419211@nixpkgs.nixlore.dev>
In-Reply-To: <165544.patch.40717afe6046@nixpkgs.nixlore.dev>
References: <165544@nixpkgs.nixlore.dev> <165544.patch.40717afe6046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165544#discussion_r834419211
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lfimg/default.nix b/pkgs/tools/misc/lfimg/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 lfrun $out/bin/lfrun

You'll want to provide and patch `cleaner` and `preview` too.

I'd put `cleaner` and `preview` in `$out/usr/share/lfimg/` rather than `$out/bin`

you might also want to add 

`$out/usr/share/lfimg/lfrc` with these contents:

```
set previewer $out/usr/share/lfimg/preview
set cleaner $out/usr/share/lfimg/cleaner
```

but with the literal path of $out so:

```
echo "set previewer $out/usr/share/lfimg/preview" > "$out/usr/share/lfimg/lfrc"
echo "set cleaner $out/usr/share/lfimg/cleaner" >> "$out/usr/share/lfimg/lfrc"
```

Maybe put in the description there's some extra installation steps they might need to do

---

I looked for a way to set that config via the cli or env vars. Although `lf` seems to add together multiple configurations. We could patch lf to also look at our `$out/usr/share/lfimg/lfrc` config :thinking:
