From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: black screen after resume from suspend
Date: Fri, 31 Mar 2023 13:32:08 +0000
Message-ID: <223690.c1491931884@nixpkgs.nixlore.dev>
In-Reply-To: <223690@nixpkgs.nixlore.dev>
References: <223690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223690#issuecomment-1491931884
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crash is due to the fact that amdgpu aborts the suspend, which leads to the kernel attempting s2idle which is not properly supported on this platform with an AMD GPU leading to the SMU failing.
