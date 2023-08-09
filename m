From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teavpn2: init at unstable-2023-07-25
Date: Wed, 09 Aug 2023 09:35:24 +0000
Message-ID: <247271.rc1288219023@nixpkgs.nixlore.dev>
In-Reply-To: <247271.rc1288149086@nixpkgs.nixlore.dev>
References: <247271@nixpkgs.nixlore.dev> <247271.rc1288149086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247271#discussion_r1288219023
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/teavpn2/nix.patch b/pkgs/tools/networking/teavpn2/nix.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/src/teavpn2/net/linux/iface.c
> +@@ -327,7 +327,8 @@ static __cold __always_inline const char *find_ip_cmd(void)
> + 		"/usr/sbin/ip",
> + 		"/usr/local/bin/ip",
> + 		"/usr/local/sbin/ip",
> +-		"/data/data/com.termux/files/usr/bin/ip"
> ++		"/data/data/com.termux/files/usr/bin/ip",
> ++		"/run/current-system/sw/bin/ip"

I still got the same error 
```
[Wed Aug  9 19:34:39 2023] Locating /bin/ip: No such file or directory
[Wed Aug  9 19:34:39 2023] Locating /sbin/ip: No such file or directory
[Wed Aug  9 19:34:39 2023] Locating /usr/bin/ip: No such file or directory
[Wed Aug  9 19:34:39 2023] Locating /usr/sbin/ip: No such file or directory
[Wed Aug  9 19:34:39 2023] Locating /usr/local/bin/ip: No such file or directory
[Wed Aug  9 19:34:39 2023] Locating /usr/local/sbin/ip: No such file or directory
[Wed Aug  9 19:34:39 2023] Locating /data/data/com.termux/files/usr/bin/ip: No such file or directory
[Wed Aug  9 19:34:39 2023] Locating ${iproute2}/bin/ip: No such file or directory
[Wed Aug  9 19:34:39 2023] Error: Cannot find ip bin executable file
```
