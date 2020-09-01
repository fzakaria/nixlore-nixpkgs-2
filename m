From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Electron updates
Date: Tue, 01 Sep 2020 19:37:51 +0000
Message-ID: <96871.rc481385704@nixpkgs.nixlore.dev>
In-Reply-To: <96871.rc481332960@nixpkgs.nixlore.dev>
References: <96871@nixpkgs.nixlore.dev> <96871.rc481332960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96871#discussion_r481385704
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/1password-gui/default.nix b/pkgs/tools/security/1password-gui/default.nix
> @@ -2,10 +2,15 @@
>  , fetchurl
>  , appimageTools
>  , makeWrapper
> -, electron
> +, electron_9

I would argue that it's important to keep the major version of Electron the same when you override the package, otherwise things tend to break in very weird and non-obvious ways. Doing things "my way" make it more obvious that you are doing something you shouldn't (changing the major version).

Another reason is that we would need to use overrides for almost all packages requiring Electron which polutes `all-packages.nix` (because hardly any package needs Electron 10, but rather some older version).

Lastly, I did the similar change treewide in 4d6411288c29adc48f16851fd83524c0944073d8 and I prefer to keep things consistent.
