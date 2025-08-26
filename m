From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker Desktop
Date: Tue, 26 Aug 2025 20:20:14 +0000
Message-ID: <228972.c3225612081@nixpkgs.nixlore.dev>
In-Reply-To: <228972@nixpkgs.nixlore.dev>
References: <228972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228972#issuecomment-3225612081
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i've made some pretty decent progress with regards to configuring the systemd service, patching the ELF binaries, and getting the thing to at least attempt to start. However, some of the binaries that are shipped with the client look for hardcoded paths for other binaries and libs. Tomorrow I'll look into wrapping the binaries (thankfully, judging by strace output they are also looking in the working directory). 

Failing that (if there's some binary that only looks for a hardcoded path), I'll bite the bullet and put the whole thing in a fhs wrapper. But I'm feeling pretty confident that, at least one way or another, getting this running is absolutely doable.

edit: i worked on this a bit more, and I'm 99% sure that somewhere in the binary for com.docker.backend, there is a hardcoded path which I don't think there's a way to get around with WrapProgram. I will try the buildfhsenv approach tomorrow.
