From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sat, 10 Oct 2020 14:30:55 +0000
Message-ID: <98299.rc502796537@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc495794372@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc495794372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r502796537
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12944,7 +12944,7 @@ in
>  
>    herqq = libsForQt514.callPackage ../development/libraries/herqq { };
>  
> -  hidapi = callPackage ../development/libraries/hidapi { };
> +  hidapi = callPackage ../development/libraries/hidapi { systemd = systemdMinimal; };

Another PR is fine --- i doubt these changes are necessary for this one at all, but I think we can still rename the variable before the big change, giving us:
```suggestion
  hidapi = callPackage ../development/libraries/hidapi { udev = systemdMinimal; };
```
and separately worry about making `udev = systemdMinimal` everywhere.
