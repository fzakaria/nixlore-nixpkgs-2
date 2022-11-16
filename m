From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesher: init at 0.2.6
Date: Wed, 16 Nov 2022 05:14:24 +0000
Message-ID: <194169.rc1023511702@nixpkgs.nixlore.dev>
In-Reply-To: <194169.rc1023510425@nixpkgs.nixlore.dev>
References: <194169@nixpkgs.nixlore.dev> <194169.rc1023510425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194169#discussion_r1023511702
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wesher/default.nix b/pkgs/servers/wesher/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    "-s" "-w" "-X main.version=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Wireguard overlay mesh network manager";
> +    homepage = "https://github.com/costela/wesher";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ tylerjl ];

@SuperSandro2000 so I tried building against `GOOS=darwin` on varying go versions (1.17, 1.18, 1.19) on different revisions of the upstream code but it looks like there isn't a combination that compiles successfully for darwin - coupled with the fact that the [releases page](https://github.com/costela/wesher/releases/tag/v0.2.6) only lists Linux artifacts, I think scoping `wesher` down solely to `platforms.linux` is probably the right choice. Would this change be acceptible?
