From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Tue, 18 May 2021 11:52:13 +0000
Message-ID: <123466.rc634303397@nixpkgs.nixlore.dev>
In-Reply-To: <123466.r661977499@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.r661977499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r634303397
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -12,15 +12,12 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [
>      "NIXOS=1" "INSTALL=install" "BINDIR=$(out)/sbin"
> -    "SYSTEMD_DIR=$(out)/lib/systemd/system"

This removes **all** of the following:
```
├── lib
│   ├── systemd
│   │   ├── system
│   │   │   ├── mdadm-grow-continue@.service
│   │   │   ├── mdadm-last-resort@.service
│   │   │   ├── mdadm-last-resort@.timer
│   │   │   ├── mdmonitor.service
│   │   │   └── mdmon@.service
│   │   └── system-shutdown
│   │       └── mdadm.shutdown
```
