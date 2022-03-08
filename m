From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Tue, 08 Mar 2022 17:09:10 +0000
Message-ID: <161298.rc821882807@nixpkgs.nixlore.dev>
In-Reply-To: <161298.rc821829131@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev> <161298.rc821829131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#discussion_r821882807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -118,7 +118,7 @@ let
>  
>        wrappedRuby = stdenv.mkDerivation {
>          name = "wrapped-ruby-${pname'}";
> -        nativeBuildInputs = [ makeWrapper ];
> +        nativeBuildInputs = [ makeBinaryWrapper ];

I don't think it's such a pain to debug such wrappers. Here with Neovim, I opened for example `./results/cewl/bin/cewl` and opened the binary wrapper interpreter from the shebang, and saw immediately the text in the binary contents:

```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper /nix/store/vchcc0l18dj4pk07jv1z4qhd27lq0ni1-ruby-2.7.5/bin/ruby \
    --set 'BUNDLE_GEMFILE' '/nix/store/9mbvhw5w5zm81ay0jf2jyx59g7a72zcr-gemfile-and-lockfile/Gemfile' \
    --unset 'BUNDLE_PATH' \
    --set 'BUNDLE_FROZEN' '1' \
    --set 'GEM_HOME' '/nix/store/as2jwqvgcginmn13qzdqh5c8dyc27i6h-cewl-ruby-env/lib/ruby/gems/2.7.0' \
    --set 'GEM_PATH' '/nix/store/as2jwqvgcginmn13qzdqh5c8dyc27i6h-cewl-ruby-env/lib/ruby/gems/2.7.0'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```

So I don't feel in any way that this effects my wrappers debugging workflow, assuming I count on `makeBinaryWrapper` that this environment is actually set before the wrapper executes the final binary, and for that we have `makeBinaryWrapper`'s golden tests.
