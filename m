From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Tue, 30 Nov 2021 15:03:00 +0000
Message-ID: <147786.rc759367141@nixpkgs.nixlore.dev>
In-Reply-To: <147786.rc759364459@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev> <147786.rc759364459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r759367141
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asusctl/statedir.patch b/pkgs/tools/misc/asusctl/statedir.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 9f0ee84..6c9b4e5 100644
> +--- a/data/asusd.service
> ++++ b/data/asusd.service
> +@@ -7,6 +7,7 @@ Before=multi-user.target
> + [Service]
> + Environment=IS_SERVICE=1
> + ExecStartPre=/bin/sleep 2
> ++ExecStartPre=/bin/mkdir -p /var/lib/asusd

Hm, StateDirectory wouldn’t create the dir for me but maybe I just typoed somewhere. Let me try that again, thanks for the heads up
