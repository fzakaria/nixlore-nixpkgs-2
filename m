From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Sun, 04 Dec 2022 12:47:23 +0000
Message-ID: <202526.c1336403649@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1336403649
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only have a system fully compiled with march=skylake. First of all booting seems to be way faster on zfs with a luks beneath. Both systems used nearly the same flack.lock with the exception of some build fixes.
> 
> ```diff
> --- none    2022-12-04 12:11:01.707783764 +0100
> +++ skylake 2022-12-04 12:21:26.912490938 +0100
> @@ -1,2 +1,2 @@
> -Startup finished in 13.787s (firmware) + 2.206s (loader) + 11.297s (kernel) + 2.295s (userspace) = 29.587s
> -graphical.target reached after 2.295s in userspace.
> +Startup finished in 6.539s (firmware) + 1.525s (loader) + 11.370s (kernel) + 2.240s (userspace) = 21.675s
> +graphical.target reached after 2.240s in userspace.
> ```
> 
> Also add a small difference for me entering the encryption password. Not sure how meaningful that data is. Could also be that my method was not very reproducible.
> 
> I don't have any other idea how to provide meaningful other results that are not purely benchmarks.
> 
> For compiling gcc-11: nixos-unstable: 30m 30s nixos-unstable-simd with march skylake: 35m 45s

Possibly a stupid question, but do you use that PR branch directly or something else which does include other commits from staging? I wanted to try that for a znver2 but fail on libxcrypt (where you pointed out that there are some changes on staging). I haven't invested to much time yet and currently cannot provide error logs (as I am not at home) but thought maybe a quick question could help me out there.
Thanks in advance and thanks for the work to bring a newer architecture level to the binary cache ♥️
