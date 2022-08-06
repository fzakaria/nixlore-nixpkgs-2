From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msmtp: resholve queue scripts
Date: Sat, 06 Aug 2022 14:03:35 +0000
Message-ID: <185343.rc939532320@nixpkgs.nixlore.dev>
In-Reply-To: <185343.patch.add9e6054c72@nixpkgs.nixlore.dev>
References: <185343@nixpkgs.nixlore.dev> <185343.patch.add9e6054c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185343#discussion_r939532320
X-GitHub-Login: Jayman2000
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

I would just not set `EMAIL_CONN_TEST` at all. According to the `connect_test()` function, not setting `EMAIL_CONN_TEST` is supposed to be the same as setting `EMAIL_CONN_TEST` to `p`. [The line that set it to `n` just recently got removed from the upstream repo.](https://git.marlam.de/gitweb/?p=msmtp.git;a=commitdiff;h=f144a9be87c4dfa7d3750a76e3f288de0d8a8253)
