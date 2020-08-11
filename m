From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Tue, 11 Aug 2020 00:14:28 +0000
Message-ID: <94881.rc468254224@nixpkgs.nixlore.dev>
In-Reply-To: <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r468254224
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -26,6 +29,16 @@ stdenv.mkDerivation rec {
>      install -Dm644 -t $out/share/zsh/site-functions contrib/_mblaze
>    '' + lib.optionalString (ruby != null) ''
>      install -Dt $out/bin contrib/msuck contrib/mblow
> +
> +    for x in `find $out/bin "(" -type f -executable ")" -or -type l`
> +    do
> +      wrapProgram $x \

I think we should probably only wrap the programs that are shell scripts. The others probably don’t need it, and Oulu feel weird to me to wrap programs that didn’t need it.

It would also be totally fine to decide that the others are out of scope for this PR, and to just concentrate on mcom for now, and fix the others later or not at all. Up to you — depends how quickly you want to get this over with!
