From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Sat, 18 Sep 2021 08:09:40 +0000
Message-ID: <136777.rc711544948@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.9415562f1f62@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.9415562f1f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r711544948
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
> @@ -153,17 +151,21 @@ in
> [...]
>      browsers = [
> -      # Firefox was disabled here, because we needed to disable p11-kit support in nss,
> -      # which is why it will not use the system certificate store for the time being.
> -      # "firefox",
> +      "firefox",
>        "chromium",
> -      "falkon",
> +      # "falkon",  # Falkon is broken because kwallet is broken.

This is ironic: I had picked falkon because I was assuming it was the most stable.
You should be able to replace it with `qutebrowser` and the error text is `Certificate error`.
