From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: resholve queue scripts
Date: Sun, 07 Aug 2022 00:36:29 +0000
Message-ID: <185343.rc939589854@nixpkgs.nixlore.dev>
In-Reply-To: <185343.rc939532320@nixpkgs.nixlore.dev>
References: <185343@nixpkgs.nixlore.dev> <185343.rc939532320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185343#discussion_r939589854
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/paths.patch b/pkgs/applications/networking/msmtp/paths.patch
> @@ -1,98 +1,64 @@
> [...]
> -@@ -108,7 +110,7 @@ LOG=~/log/msmtp.queue.log
> +@@ -108,7 +111,7 @@ LOG=~/log/msmtp.queue.log
>   ##
>   #EMAIL_CONN_NOTEST=y                 # deprecated ; use below var
>   #EMAIL_CONN_TEST={x| |p|P|n|s}       # see settings above for EMAIL_CONN_TEST
>  -EMAIL_CONN_TEST=n
> -+EMAIL_CONN_TEST=@test@
> ++EMAIL_CONN_TEST=${MSMTP_CONN_TEST:-n}

With the recent upstream changes, that makes sense - also means patching less which is definitely a plus!
