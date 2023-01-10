From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Tue, 10 Jan 2023 22:12:12 +0000
Message-ID: <210102.rc1066396500@nixpkgs.nixlore.dev>
In-Reply-To: <210102.rc1066355829@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.rc1066355829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1066396500
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fake-uname/fake-uname.sh b/pkgs/build-support/fake-uname/fake-uname.sh
> @@ -0,0 +1,179 @@
> [...]
> +NODENAME_VAL=nixpkgs
> +KERNEL_RELEASE_VAL=@modDirVersion@
> +# #1-NixOS SMP PREEMPT_DYNAMIC Wed Dec 14 10:41:06 UTC 2022
> +KERNEL_VERSION_VAL="#1-NixOS Tue Jan 1 00:00:00 UTC 1980"
> +MACHINE_VAL=@processor@
> +PROCESSOR_VAL=unknown
> +HARDWARE_PLATFORM_VAL=unknown
> +OPERATING_SYSTEM_VAL=GNU/Linux

~IMHO there is no reason for a nixlang expression to need the value of `uname -o` at eval-time, is there?~

~Maybe put the table with those values in this package so people don't use it from random expressions without a good reason.  If a good reason appears we can always move it out of `fake-uname` into `lib/systems`.~

Edit: sorry, I had this confused with `uname -a`.

Let me look into this.
