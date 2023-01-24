From: "InnovativeInventor" <InnovativeInventor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Tue, 24 Jan 2023 04:10:23 +0000
Message-ID: <208841.rc1084799286@nixpkgs.nixlore.dev>
In-Reply-To: <208841.rc1084633466@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev> <208841.rc1084633466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#discussion_r1084799286
X-GitHub-Login: InnovativeInventor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -33,12 +33,11 @@ python3Packages.buildPythonApplication rec {
>        --bash <($out/bin/borgmatic --bash-completion)
> 
>      mkdir -p $out/lib/systemd/system
> -    cp sample/systemd/borgmatic.timer $out/lib/systemd/system/

Yep. I tested this on my machine. It's also worth noting that `sample/systemd/borgmatic.timer` is intended to be a sample/example systemd file, so it's ok if we use a more nix-y `systemd.services.borgmatic.startAt` instead.
