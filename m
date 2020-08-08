From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Sat, 08 Aug 2020 17:00:38 +0000
Message-ID: <94881.rc467483964@nixpkgs.nixlore.dev>
In-Reply-To: <94881.rc467480784@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.rc467480784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r467483964
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -26,6 +28,7 @@ stdenv.mkDerivation rec {
>      install -Dm644 -t $out/share/zsh/site-functions contrib/_mblaze
>    '' + lib.optionalString (ruby != null) ''
>      install -Dt $out/bin contrib/msuck contrib/mblow
> +    wrapProgram $out/bin/mcom --prefix PATH : ${lib.makeBinPath [ file ]}

I just realized that your piece of code is the answer to my last question…
