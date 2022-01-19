From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTest: document wait for stdout behavior, fix #144613
Date: Wed, 19 Jan 2022 10:54:13 +0000
Message-ID: <144679.rc787627612@nixpkgs.nixlore.dev>
In-Reply-To: <144679.rc787578153@nixpkgs.nixlore.dev>
References: <144679@nixpkgs.nixlore.dev> <144679.rc787578153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144679#discussion_r787627612
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreswan.nix b/nixos/tests/libreswan.nix
> @@ -100,7 +100,7 @@ in
>            Starts eavesdropping on Alice and Bob
>            """
>            match = "src host alice and dst host bob"
> -          eve.execute(f"tcpdump -i br0 -c 1 -Avv {match} >/tmp/log &")
> +          eve.execute(f"tcpdump -i br0 -c 1 -Avv {match} >/tmp/log >&2 &")

I understand, thank you. It's just that it's hard to keep up with everything happening in nixpkgs.
I lost some time, but that mostly on me for not noticing this commit sooner.
