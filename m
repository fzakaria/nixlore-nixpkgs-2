From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill: init at 0.2.1
Date: Fri, 16 Jul 2021 08:19:27 +0000
Message-ID: <129881.rc671058681@nixpkgs.nixlore.dev>
In-Reply-To: <129881.patch.6ca65a0946d9@nixpkgs.nixlore.dev>
References: <129881@nixpkgs.nixlore.dev> <129881.patch.6ca65a0946d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129881#discussion_r671058681
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18021,6 +18021,8 @@ in
>  
>    quicksynergy = callPackage ../applications/misc/quicksynergy { };
>  
> +  quill = callPackage ../tools/security/quill { };
> +

For supporting the build on darwin:
```suggestion
  quill = callPackage ../tools/security/quill { 
    inherit (darwin.apple_sdk.frameworks) Security;  
  };

```
