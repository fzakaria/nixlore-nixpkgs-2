From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable TCP_CONG_ADVANCED
Date: Thu, 04 Nov 2021 18:37:08 +0000
Message-ID: <144641.rc743108101@nixpkgs.nixlore.dev>
In-Reply-To: <144641.patch.555aa76120a4@nixpkgs.nixlore.dev>
References: <144641@nixpkgs.nixlore.dev> <144641.patch.555aa76120a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144641#discussion_r743108101
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -212,6 +212,8 @@ let
>        MPTCP           = whenAtLeast "5.6" yes;
>        MPTCP_IPV6      = whenAtLeast "5.6" yes;
>        INET_MPTCP_DIAG = whenAtLeast "5.9" (mkDefault module);
> +    } // optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
> +      TCP_CONG_ADVANCED = yes;

Can you move this into the main attrset and write it like this:

```
TCP_CONG_ADVANCED = mkIf (stdenv.hostPlatform.system == "aarch64-linux") yes;
```

Adding a comment as to why it's needed would be good. You can imagine someone passing by and thinking it's _only_ being enabled for aarch64, which isn't the case (given the default behavior for x86_64)
