From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Tue, 28 Mar 2023 21:59:32 +0000
Message-ID: <217233.c1487646724@nixpkgs.nixlore.dev>
In-Reply-To: <217233@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#issuecomment-1487646724
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long radio silence, I sort of forgot about this PR.

[This page](https://docs.volta.sh/advanced/installers#skipping-volta-setup) explains the setup process quite nicely. Specifically (emphasis mine):

> The Volta shim directory needs to be added to the PATH as well, so that the shims will work as expected as well. The shim directory is at $VOLTA_HOME/bin (%VOLTA_HOME%\bin on Windows), **where VOLTA_HOME is defaulted to:**
> 
>     ~/.volta on Unix
>     %LOCALAPPDATA%\Volta on Windows
> 

The Nix package will only handle the first mandatory step, that is, distributing the binaries. The second mandatory step, the shell setup, can be done either manually, by updating `PATH`, or through `volta setup`
