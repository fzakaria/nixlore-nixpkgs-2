From: "minhuw" <minhuw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Thu, 22 Feb 2024 09:56:59 +0000
Message-ID: <153343.c1959087047@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-1959087047
X-GitHub-Login: minhuw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered a similar issue as @jordanisaacs, and after some investigation, I realized that I had forgotten to update the `extra-sandbox-paths` setting in my nix.conf file. Once I added `extra-sandbox-paths = /nix/var/cache/ccache` to my nix.conf, the problem was resolved.

Initially, I wasn't receiving any error messages from `ccache` because its output was being redirected to /dev/null in the kernel compilation script. However, after removing these redirects with a simple patch, I was able to view the raw `ccache` output and identify the underlying problem.

I hope this information helps others who might encounter a similar issue.
