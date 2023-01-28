From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Sat, 28 Jan 2023 02:32:42 +0000
Message-ID: <209536.c1407262243@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1407262243
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried building lldb on Darwin x86_64. I have patches which will likely fix the two issues mentioned in @misuzu's comment. They will take a while to build on my old laptop though. See attached:
> > 
> > * [0001-llvmPackages_15.lldb-work-around-missing-CPU_SUBTYPE.patch.txt](https://github.com/NixOS/nixpkgs/files/10524268/0001-llvmPackages_15.lldb-work-around-missing-CPU_SUBTYPE.patch.txt)
> > * [0002-Libsystem-add-missing-include-file-bsm-audit_session.patch.txt](https://github.com/NixOS/nixpkgs/files/10524266/0002-Libsystem-add-missing-include-file-bsm-audit_session.patch.txt)
> > 
> > EDIT: My Libsystem patch doesn't work yet. I'll continue working on it.
> > EDIT: The lldb patch doesn't work either. 🙈 I'll fix it.
> 
> I don't think lldb is blocking zig and I think I saw patch in the other PR to fix lldb on darwin (so I didn't investigated that build failure). Unless I am wrong what is blocking is test failure in main compiler.



> I tried building lldb on Darwin x86_64. I have patches which will likely fix the two issues mentioned in @misuzu's comment. They will take a while to build on my old laptop though. See attached:
> 
> * [0001-llvmPackages_15.lldb-work-around-missing-CPU_SUBTYPE.patch.txt](https://github.com/NixOS/nixpkgs/files/10524268/0001-llvmPackages_15.lldb-work-around-missing-CPU_SUBTYPE.patch.txt)
> * [0002-Libsystem-add-missing-include-file-bsm-audit_session.patch.txt](https://github.com/NixOS/nixpkgs/files/10524266/0002-Libsystem-add-missing-include-file-bsm-audit_session.patch.txt)
> 
> EDIT: My Libsystem patch doesn't work yet. I'll continue working on it.
> 
> EDIT: The lldb patch doesn't work either. 🙈 I'll fix it.

We can just apply https://github.com/NixOS/nixpkgs/commit/1d3ca42323ce573a12dccf2590e3b18454a58289 in the other PR.
