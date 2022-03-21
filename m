From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable BPF_UNPRIV_DEFAULT_OFF in 5.15
Date: Mon, 21 Mar 2022 13:50:41 +0000
Message-ID: <165043.c1073921636@nixpkgs.nixlore.dev>
In-Reply-To: <165043@nixpkgs.nixlore.dev>
References: <165043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165043#issuecomment-1073921636
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux/master:

```
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 65) config BPF_UNPRIV_DEFAULT_OFF
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 66)    bool "Disable unprivileged BPF by default"
8a03e56b253e9 (Pawan Gupta     2021-10-29 12:43:54 -0700 67)    default y
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 68)    depends on BPF_SYSCALL
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 69)    help
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 70)      Disables unprivileged BPF by default by setting the corresponding
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 71)      /proc/sys/kernel/unprivileged_bpf_disabled knob to 2. An admin can
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 72)      still reenable it by setting it to 0 later on, or permanently
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 73)      disable it by setting it to 1 (from which no other transition to
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 74)      0 is possible anymore).
08389d888287c (Daniel Borkmann 2021-05-11 22:35:17 +0200 75) 
8a03e56b253e9 (Pawan Gupta     2021-10-29 12:43:54 -0700 76)      Unprivileged BPF could be used to exploit certain potential
8a03e56b253e9 (Pawan Gupta     2021-10-29 12:43:54 -0700 77)      speculative execution side-channel vulnerabilities on unmitigated
8a03e56b253e9 (Pawan Gupta     2021-10-29 12:43:54 -0700 78)      affected hardware.
8a03e56b253e9 (Pawan Gupta     2021-10-29 12:43:54 -0700 79) 
8a03e56b253e9 (Pawan Gupta     2021-10-29 12:43:54 -0700 80)      If you are unsure how to answer this question, answer Y.
```

```
❯ git describe 8a03e56b253e9
v5.15-rc3-1146-g8a03e56b253e
```

So it really should've been in v5.15 and yet it is not on v5.15.30. Am I holding this wrong?

```
❯ git tag --contains 8a03e56b253e9
v5.16
v5.16-rc1
v5.16-rc2
v5.16-rc3
v5.16-rc4
v5.16-rc5
v5.16-rc6
v5.16-rc7
v5.16-rc8
v5.16.1
v5.16.10
v5.16.11
v5.16.12
v5.16.13
v5.16.14
v5.16.15
v5.16.16
v5.16.2
v5.16.3
v5.16.4
v5.16.5
v5.16.6
v5.16.7
v5.16.8
v5.16.9
v5.17
v5.17-rc1
v5.17-rc2
v5.17-rc3
v5.17-rc4
v5.17-rc5
v5.17-rc6
v5.17-rc7
v5.17-rc8
```

Annoying. Thanks for fixing this!
