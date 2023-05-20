From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Sat, 20 May 2023 02:02:31 +0000
Message-ID: <228506.c1555425778@nixpkgs.nixlore.dev>
In-Reply-To: <228506@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#issuecomment-1555425778
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently what has been happening is the issue mentioned here: #29048. If I change the path to be in the current system environment and install it via `environment.systemPackages` it works, but that seems wrong.

I am not aware of other workaround.

However, note that running apps with such a huge attack surface as GUI libraries are as root is discouraged. Ideal solution would be splitting out a small privileged helper program and running the GUI as the regular user, see also [pkexec(1)](https://www.freedesktop.org/software/polkit/docs/latest/pkexec.1.html#pkexec-security-notes):

> The environment that *`PROGRAM`* will run it, will be set to a minimal known and safe environment in order to avoid injecting code through `LD_LIBRARY_PATH` or similar mechanisms. \[…\] As a result, **pkexec** will not by default allow you to run X11 applications as another user since the `$DISPLAY` and `$XAUTHORITY` environment variables are not set. These two variables will be retained if the *org.freedesktop.policykit.exec.allow_gui* annotation on an action is set to a nonempty value; this is discouraged, though, and should only be used for legacy programs.
