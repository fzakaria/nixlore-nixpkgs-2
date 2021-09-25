From: "dbusan" <dbusan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.8 installation not detecting other installed gr-packages
Date: Sat, 25 Sep 2021 01:35:37 +0000
Message-ID: <139334.c926990442@nixpkgs.nixlore.dev>
In-Reply-To: <139334@nixpkgs.nixlore.dev>
References: <139334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139334#issuecomment-926990442
X-GitHub-Login: dbusan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor thank you for your help. If I was using nix only (not nixOS), where would my configuration.nix file be located? I tried finding an answer on google, but I could not get a straight answer.

@doronbehar That is very helpful and insightful! You are correct, this is my first go at using nix at all.

I was able to successfully get gnuradio with limesdr installed after removing my old /nix installation and installing the **nix-unstable-installer**. I did have to create a ```~/.config/nix/nix.conf``` file and add ```experimental-features = nix-command ca-references``` inside it to get the above command to work within WSL2.
For reference, I am using WSL2 with GWSL to run Gnuradio under windows, and whilst I cannot use the LimeSDR sink/source directly under there, I can use this technique to install other pkgs to work with Gnuradio. It is fairly straightforward to replace the LimeSDR source with a UDP source or something else and keep most of my flowgraphs the same.

Regarding the final mention:

> I think with `nix-env` you can also install that wrapped gnuradio3_8 derivation with (untested):
>
> ```
> nix-env -f<nixpkgs> -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'
> ```
This is probably something of my doing, but this command fails with with the following error.
```@console
dbusan@ubuntu:~$ nix-env -f<nixpkgs> -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'
bash: nixpkgs: No such file or directory
```
Finally, I will investigate home-manager as well; but from my perspective, using the **nix-unstable-installer** along with the proposed install command solved my issue.

Thank you for your help.
