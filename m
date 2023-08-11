From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam hangs on startup, potentially because of Mesa 23.1.4
Date: Fri, 11 Aug 2023 06:49:52 +0000
Message-ID: <248439.c1674283206@nixpkgs.nixlore.dev>
In-Reply-To: <248439@nixpkgs.nixlore.dev>
References: <248439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248439#issuecomment-1674283206
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a black screen and hang on the "logging in" window on my laptop's i7-1185G7 iGPU on Mesa 23.1.4 too.

Edit: downgrading Mesa to 23.1.3 fixes it on this machine as well.

Edit edit: I see this in `dmesg` when starting Steam on this machine:

```
[   99.021707] x86/split lock detection: #AC: CJobMgr::m_Work/2549 took a split_lock trap at address: 0xf5eb249f
[   99.111616] x86/split lock detection: #AC: CSystemManager:/2562 took a split_lock trap at address: 0xf5eb249f
[   99.191270] x86/split lock detection: #AC: CJobMgr::m_Work/2563 took a split_lock trap at address: 0xf5eb249f
[   99.327595] x86/split lock detection: #AC: CNet Encrypt:0/2605 took a split_lock trap at address: 0xf5eb249f
[   99.566188] x86/split lock detection: #AC: CJobMgr::m_Work/2609 took a split_lock trap at address: 0xf5eb249f
[  100.759076] x86/split lock detection: #AC: CJobMgr::m_Work/2663 took a split_lock trap at address: 0xf5eb249f
```
