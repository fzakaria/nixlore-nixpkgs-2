From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: cleanup common-config after drop of 4.9
Date: Mon, 21 Nov 2022 15:02:13 +0000
Message-ID: <201845.c1322197096@nixpkgs.nixlore.dev>
In-Reply-To: <201845@nixpkgs.nixlore.dev>
References: <201845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201845#issuecomment-1322197096
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On 6.0.Z the following options are unused:
> 
> ```
> warning: unused option: ANDROID
> warning: unused option: DEBUG_INFO_BTF
> warning: unused option: DEBUG_STACKOVERFLOW
> warning: unused option: EXT4_ENCRYPTION
> warning: unused option: F2FS_FS_ENCRYPTION
> warning: unused option: INET_DIAG_DESTROY
> warning: unused option: INET_MPTCP_DIAG
> warning: unused option: INET_RAW_DIAG
> warning: unused option: INET_TCP_DIAG
> warning: unused option: INET_UDP_DIAG
> warning: unused option: IO_STRICT_DEVMEM
> warning: unused option: MODULE_ALLOW_BTF_MISMATCH
> warning: unused option: RCU_PERF_TEST
> ```

We can land this without it, but it'd be great to:
1. If the option just changed names, then update the name
2. If the option is gone (e.f. `CONFIG_ANDROID`) then gate it to not be applied to kernels >= `6.0`
