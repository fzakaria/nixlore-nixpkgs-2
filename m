From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: don't try restart deleted sockets
Date: Fri, 12 Mar 2021 11:21:22 +0000
Message-ID: <115927.rc593100043@nixpkgs.nixlore.dev>
In-Reply-To: <115927.rc593074505@nixpkgs.nixlore.dev>
References: <115927@nixpkgs.nixlore.dev> <115927.rc593074505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115927#discussion_r593100043
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -243,9 +243,13 @@ sub fingerprintUnit {
> [...]
> -                                    $socketActivated = 1;
> +                                    # Only restart sockets that actually
> +                                    # exist in new configuration:
> +                                    if (-e "$out/etc/systemd/system/$socket") {
> +                                        $unitsToStart{$socket} = 1;
> +                                        recordUnit($startListFile, $socket);
> +                                        $socketActivated = 1;
> +                                    }

Oh. Ignore this message. Might have been my own patch.
