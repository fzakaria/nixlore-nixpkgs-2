From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: fix build on darwin
Date: Wed, 10 Aug 2022 13:38:34 +0000
Message-ID: <185853.rc942463494@nixpkgs.nixlore.dev>
In-Reply-To: <185853.rc942261871@nixpkgs.nixlore.dev>
References: <185853@nixpkgs.nixlore.dev> <185853.rc942261871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185853#discussion_r942463494
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -28,6 +30,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-pqj1LwRdOK2CUu3hYIsogQIXxWzShDuKEbDTbtWkgnQ=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

Hi! I don't think we use Duktape on Darwin, see [this](https://github.com/wegank/nixpkgs/blob/fbecd4daec0040b5a943fc53b0731f78e9d2dea7/pkgs/development/libraries/libproxy/default.nix#L53-L55):

```nix
  buildInputs = [
    pcre
    python3
    zlib
  ] ++ lib.optionals enableJavaScript [
    (if stdenv.hostPlatform.isDarwin then JavaScriptCore else duktape)
  ] ++ (if stdenv.hostPlatform.isDarwin then [
    SystemConfiguration
    CoreFoundation
  ] else [
    glib
    dbus
    networkmanager
  ]);
```

Also in the `nix log`:

```bash
libproxy> -- Checking for module 'duktape'
libproxy> --   No package 'duktape' found
libproxy> MODULES TO BUILD:
libproxy>               config_pacrunner
libproxy>               config_envvar
libproxy>               config_sysconfig
libproxy>               config_gnome
libproxy>               config_gnome3
libproxy>       m       config_kde
libproxy>       *       config_macosx
libproxy>               config_w32reg
libproxy>       *       ignore_domain
libproxy>       *       ignore_hostname
libproxy>       *       ignore_ip
libproxy>               network_networkmanager
libproxy>               pacrunner_mozjs
libproxy>               pacrunner_natus
libproxy>       *       pacrunner_webkit
libproxy>               pacrunner_duktape
libproxy>       *       wpad_dns_alias
libproxy> 1 pacrunner(s) are enabled
```
