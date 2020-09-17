From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11.vulkan_beta: init at 450.56.11
Date: Thu, 17 Sep 2020 15:12:59 +0000
Message-ID: <97882.rc490332143@nixpkgs.nixlore.dev>
In-Reply-To: <97882.patch.a68646814b5e@nixpkgs.nixlore.dev>
References: <97882@nixpkgs.nixlore.dev> <97882.patch.a68646814b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97882#discussion_r490332143
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -1,8 +1,11 @@
>  { version
> +, url ? null
>  , sha256_32bit ? null
>  , sha256_64bit
>  , settingsSha256
> +, settingsVersion ? null

```suggestion
, settingsVersion ? version
```
would remove the need for `...}@args` and lines like `persistencedVersion = args.persistencedVersion or version;`
