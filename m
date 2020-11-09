From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Mon, 09 Nov 2020 09:39:24 +0000
Message-ID: <102662.rc519671234@nixpkgs.nixlore.dev>
In-Reply-To: <102662.patch.cd3a665f281f@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev> <102662.patch.cd3a665f281f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#discussion_r519671234
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -332,5 +332,6 @@ stdenv.mkDerivation rec {
>      ];
>      platforms = platforms.linux;
>      license = licenses.mpl20;
> +    timeout = 28800; # eight hours

```suggestion
    timeout = 8 * 3600;
```

Why though? This seems pointless when the default is 10 hours on hydra.
If the timeout is for non-hydra builds, it can be changed directly on the release branch, because it doesn't cause a rebuild.
