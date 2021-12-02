From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Thu, 02 Dec 2021 14:05:39 +0000
Message-ID: <148257.rc761123339@nixpkgs.nixlore.dev>
In-Reply-To: <148257.patch.bed1ee054887@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.patch.bed1ee054887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761123339
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -113,6 +111,7 @@ stdenv.mkDerivation rec {
>      at-spi2-core
>      enchant2
>      libepoxy
> +    geoclue2

You still need to have this conditional

```nix
] ++ lib.optionals (geoclue2 != null) [
  geoclue2
] ++ [
```

since `null` tends to cause issues in inputs.

And at that point, it might still be preferable to use an explicit `enableGeolocation` argument and add `"-DUSE_LIBSECRET=${lib.boolToString enableGeolocation}"` to `cmakeFlags`.
