From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcc: 0.23.0 -> 0.24.0
Date: Sat, 15 Jan 2022 08:21:31 +0000
Message-ID: <155080.c1013642106@nixpkgs.nixlore.dev>
In-Reply-To: <155080@nixpkgs.nixlore.dev>
References: <155080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155080#issuecomment-1013642106
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crashes with bpftrace calling a bcc function calling something in libbpf, but that's using the system's libbpf and not the one it was built with, so that won't work well:
```
#0  0x00007ffff011a5d1 in __strlen_avx2 ()
   from /nix/store/s9qbqh7gzacs7h68b2jfmn9l6q4jwfjz-glibc-2.33-59/lib/libc.so.6
#1  0x00007ffff002cd75 in __vfprintf_internal ()
   from /nix/store/s9qbqh7gzacs7h68b2jfmn9l6q4jwfjz-glibc-2.33-59/lib/libc.so.6
#2  0x00007ffff002d543 in buffered_vfprintf ()
   from /nix/store/s9qbqh7gzacs7h68b2jfmn9l6q4jwfjz-glibc-2.33-59/lib/libc.so.6
#3  0x00007ffff002c445 in __vfprintf_internal ()
   from /nix/store/s9qbqh7gzacs7h68b2jfmn9l6q4jwfjz-glibc-2.33-59/lib/libc.so.6
#4  0x00007ffff7f84b7b in libbpf_print ()
   from /nix/store/kgsfd3zvjgmpal75qnyrhk2jvs7ibs70-libbpf-0.6.1/lib/libbpf.so.0
#5  0x00007ffff7f91064 in __bpf_object__open_xattr.constprop.0 ()
   from /nix/store/kgsfd3zvjgmpal75qnyrhk2jvs7ibs70-libbpf-0.6.1/lib/libbpf.so.0
#6  0x00007ffff7f91147 in bpf_object.open_xattr ()
   from /nix/store/kgsfd3zvjgmpal75qnyrhk2jvs7ibs70-libbpf-0.6.1/lib/libbpf.so.0
#7  0x00007ffff7f9851d in bpf_prog_load_xattr ()
   from /nix/store/kgsfd3zvjgmpal75qnyrhk2jvs7ibs70-libbpf-0.6.1/lib/libbpf.so.0
#8  0x00007ffff7f98723 in bpf_prog_load_deprecated ()
   from /nix/store/kgsfd3zvjgmpal75qnyrhk2jvs7ibs70-libbpf-0.6.1/lib/libbpf.so.0
#9  0x00007ffff667c5de in libbpf_bpf_prog_load ()
   from /nix/store/wzrn7wp5809ryphzlqshj8jzxq1jf9b1-bcc-0.24.0/lib/libbcc_bpf.so.0
#10 0x00007ffff667d6a5 in bcc_prog_load_xattr ()
   from /nix/store/wzrn7wp5809ryphzlqshj8jzxq1jf9b1-bcc-0.24.0/lib/libbcc_bpf.so.0
#11 0x00007ffff667de93 in bcc_prog_load ()
   from /nix/store/wzrn7wp5809ryphzlqshj8jzxq1jf9b1-bcc-0.24.0/lib/libbcc_bpf.so.0
#12 0x000000000049b57f in bpftrace::try_load(libbpf::bpf_prog_type, bpf_insn*, unsigned long, char const*) ()
#13 0x000000000049b877 in bpftrace::BPFfeature::detect_prog_type(libbpf::bpf_prog_type, char const*)
    ()
#14 0x00000000005498fe in bpftrace::ast::SemanticAnalyser::visit(bpftrace::ast::AttachPoint&) ()
#15 0x000000000054a1ac in bpftrace::ast::SemanticAnalyser::visit(bpftrace::ast::Probe&) ()
#16 0x000000000053b2c0 in bpftrace::ast::SemanticAnalyser::visit(bpftrace::ast::Program&) ()
#17 0x000000000053c42d in bpftrace::ast::SemanticAnalyser::analyse() ()
#18 0x000000000043ed1f in main ()
```

I guess it's time to ask upstream to cut a new release so we can update all of them at the same time? :/
I'm not sure how we can make this work otherwise... It's probably possible to keep a bcc23 around for bpftrace but that's a bit meh as well, what do you think?
