From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable BPF_UNPRIV_DEFAULT_OFF on 5.10 and later
Date: Mon, 17 Jan 2022 01:29:51 +0000
Message-ID: <154994.c1014055719@nixpkgs.nixlore.dev>
In-Reply-To: <154994@nixpkgs.nixlore.dev>
References: <154994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154994#issuecomment-1014055719
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This somehow seems to break building certain kernel configs like this:
```
GOT: make[1]: Leaving directory '/build/linux-5.10.89/build'
GOT: make: Leaving directory '/build/linux-5.10.89'
error: unused option: BPF_UNPRIV_DEFAULT_OFF
warning: unused option: DEBUG_INFO_BTF
warning: unused option: DEBUG_STACKOVERFLOW
warning: unused option: EXT4_ENCRYPTION
warning: unused option: F2FS_FS_ENCRYPTION
warning: unused option: INET_DIAG_DESTROY
warning: unused option: INET_MPTCP_DIAG
warning: unused option: INET_RAW_DIAG
warning: unused option: INET_TCP_DIAG
warning: unused option: INET_UDP_DIAG
warning: unused option: RCU_PERF_TEST
warning: unused option: SECURITY_WRITABLE_HOOKS
warning: option not set correctly: STRICT_DEVMEM (wanted 'y', got 'n')
warning: unused option: XEN_SCRUB_PAGES
warning: unused option: XEN_SELFBALLOONING
warning: unused option: XEN_STUB
warning: unused option: XEN_TMEM
builder for '/nix/store/584piwc771lcqj8v844j0wv1x33b4qp3-linux-config-5.10.89.drv' failed with exit code 255
```
