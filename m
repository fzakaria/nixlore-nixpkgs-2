From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] target-isns: init at 0.6.8
Date: Sat, 09 Jan 2021 17:56:06 +0000
Message-ID: <108866.rc554453833@nixpkgs.nixlore.dev>
In-Reply-To: <108866.r564799568@nixpkgs.nixlore.dev>
References: <108866@nixpkgs.nixlore.dev> <108866.r564799568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108866#discussion_r554453833
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/targetisns/install_prefix_path.patch b/pkgs/os-specific/linux/targetisns/install_prefix_path.patch
> @@ -0,0 +1,17 @@
> [...]
> + 
> + add_subdirectory(src)
> +-install(FILES target-isns.conf DESTINATION /etc/)
> ++install(FILES target-isns.conf DESTINATION ${CMAKE_INSTALL_PREFIX}/etc/)
> + install(FILES target-isns.8 DESTINATION ${CMAKE_INSTALL_PREFIX}/share/man/man8/)
> + if (SUPPORT_SYSTEMD)
> +-  install(FILES target-isns.service DESTINATION /usr/lib/systemd/system/)
> ++  install(FILES target-isns.service DESTINATION ${CMAKE_INSTALL_PREFIX}/usr/lib/systemd/system/)

I don't think this should include `/usr`.

If these are meant to be used with `systemd.packages`, I think that only works in `lib/systemd/system`. I might be wrong about that, though.
