From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: Disable PrivateTmp setting for Netdata service
Date: Thu, 01 Jul 2021 05:12:13 +0000
Message-ID: <127382.rc661979779@nixpkgs.nixlore.dev>
In-Reply-To: <127382.patch.67c858965b42@nixpkgs.nixlore.dev>
References: <127382@nixpkgs.nixlore.dev> <127382.patch.67c858965b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127382#discussion_r661979779
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -42,6 +42,10 @@ in stdenv.mkDerivation rec {
>      # required to prevent plugins from relying on /etc
>      # and /var
>      ./no-files-in-etc-and-var.patch
> +    # required to put IPC socket in globally accessible
> +    # directory, until a proper solurion is provided
> +    # upstream

```suggestion
    # The current IPC location is unsafe as it writes
    # a fixed path in /tmp, which is world-writable.
    # Therefore we put it into `/run/netdata`, which is owned
    # by netdata only.
```
