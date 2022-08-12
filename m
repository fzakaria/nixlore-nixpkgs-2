From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: 1.8.20 -> 1.8.22
Date: Fri, 12 Aug 2022 11:14:08 +0000
Message-ID: <186221.rc944364121@nixpkgs.nixlore.dev>
In-Reply-To: <186221.patch.0b41ccd560f5@nixpkgs.nixlore.dev>
References: <186221@nixpkgs.nixlore.dev> <186221.patch.0b41ccd560f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186221#discussion_r944364121
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/paths.patch b/pkgs/applications/networking/msmtp/paths.patch
> @@ -1,45 +1,43 @@
> [...]
>     fi
>   
>  +  if [ "$JOURNAL" == "Y" ]; then
> -+    for ARG ; do
> -+      [ -n "$ARG" ] && \
> ++    for ARG; do
> ++      [ -n "$ARG" ] &&
>  +        echo "$ARG" | systemd-cat -t $NAME -p info

I would quote `$NAME` here. It’s not necessary since we know that `NAME` won’t contain spaces, but there’s a small chance that it could contain spaces in the future. (At the moment, I’m biased towards always quoting variables because [this issue](https://github.com/marlam/msmtp-mirror/issues/87) was annoying to deal with and annoying to fix).
