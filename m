From: "elvetemedve" <elvetemedve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: add Systemd sandboxing configuration
Date: Tue, 31 Jan 2023 19:39:04 +0000
Message-ID: <211096.rc1092395200@nixpkgs.nixlore.dev>
In-Reply-To: <211096.rc1071326529@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev> <211096.rc1071326529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096#discussion_r1092395200
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -60,6 +60,56 @@ in
> [...]
>          Restart = "on-failure";
> +        
> +        # Sandboxing
> +        CapabilityBoundingSet = [
> +          "CAP_NET_BIND_SERVICE"
> +        ];
> +        ExecPaths = [
> +          "${builtins.storeDir}"

I'm on the same. The problem is they wrote flaky tests depending on the actual year. 

For example:
```
Failed ParseDateTimeGoLangTest [4 ms]
  Error Message:
     Expected: 2021-09-14 07:00:00
  But was:  2022-09-14 07:00:00
```
https://github.com/Jackett/Jackett/blob/v0.20.2264/src/Jackett.Test/Common/Utils/DateTimeUtilTests.cs#L154

If you look at the [same test on `master`](https://github.com/Jackett/Jackett/blob/master/src/Jackett.Test/Common/Utils/DateTimeUtilTests.cs#L160), you can see the year has been updated in the test to get it passing again.

What I don't understand is why I don't get the binary package from cache.nixos.org.
