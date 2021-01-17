From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Sun, 17 Jan 2021 17:00:29 +0000
Message-ID: <93305.rc559208751@nixpkgs.nixlore.dev>
In-Reply-To: <93305.patch.7b285fb877a7@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.patch.7b285fb877a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r559208751
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -719,44 +766,33 @@ in
>              ExecStart = "${pkgs.postfix}/bin/postfix start";
>              ExecStop = "${pkgs.postfix}/bin/postfix stop";
>              ExecReload = "${pkgs.postfix}/bin/postfix reload";
> +            ExecStartPre = "+${preStartScript}";
> +
> +            ReadWritePaths = [ "/var/lib/postfix" "/var/spool/mail" ];
> +
> +            CapabilityBoundingSet = [ "CAP_DAC_OVERRIDE" "CAP_NET_BIND_SERVICE" "CAP_SETGID" "CAP_SETUID" ];

@tnias Have you checked if postfix drops these capabilities for its less-privileged childs?
Otherwise it might make postfix less secure than it was before (those capabilities allow to read/write arbitrary files and change to different users/groups).
