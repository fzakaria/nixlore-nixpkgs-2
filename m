From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: allow hourly frequency
Date: Fri, 10 Sep 2021 10:56:23 +0000
Message-ID: <136630.rc706089316@nixpkgs.nixlore.dev>
In-Reply-To: <136630.rc704192080@nixpkgs.nixlore.dev>
References: <136630@nixpkgs.nixlore.dev> <136630.rc704192080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136630#discussion_r706089316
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

We should leave it the way it is now. Users who have many jobs running at the same time can override `systemd.services.logrotate.startAt` to suit there needs if they have issues (which they shouldn't).

I think it is time to click merge. Any objections?
