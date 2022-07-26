From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Tue, 26 Jul 2022 05:38:31 +0000
Message-ID: <182824.c1195027053@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1195027053
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>After many attempts I got it working with capabilities = "cap_dac_override,cap_sys_admin+p" [...]

I originally thought I could use `strace` to find the syscalls that were lacking permissions, but one cannot run strace on nixos setuid- or capabilities wrappers. And doing `sudo strace [...]` as a workaround bypasses every permission check, so it's useless.

Any ideas? Or is `while (program_behaves_badly()) { try_new_capabilities(); }` the best we can do?

EDIT: Typo.
