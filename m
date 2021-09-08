From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: allow hourly frequency
Date: Wed, 08 Sep 2021 16:13:15 +0000
Message-ID: <136630.rc704571970@nixpkgs.nixlore.dev>
In-Reply-To: <136630.rc704192080@nixpkgs.nixlore.dev>
References: <136630@nixpkgs.nixlore.dev> <136630.rc704192080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136630#discussion_r704571970
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -155,7 +155,7 @@ in
>      systemd.services.logrotate = {
>        description = "Logrotate Service";
>        wantedBy = [ "multi-user.target" ];
> -      startAt = "*-*-* *:05:00";

That isn't actually how `logrotate` works, though a reasonable assumption if you're unfamiliar with it. When `logrotate` runs it will execute all outstanding rotations so you want it to run hourly usually.
