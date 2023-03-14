From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:56:07 +0000
Message-ID: <221204.rc1136323117@nixpkgs.nixlore.dev>
In-Reply-To: <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136323117
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -238,7 +247,12 @@ rec {
>      # Prefix to check for
>      pref:
>      # Input string
> -    str: substring 0 (stringLength pref) str == pref;
> +    str:
> +    # Before 23.05, strings would be added to the store before comparing. This was too unexpected.

```suggestion
    # Before 23.05, paths would be copied to the store before converting them to strings and comparing. This was surprising and confusing.
```

Also the other instance
