From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2023-07-04
Date: Sat, 08 Jul 2023 15:02:02 +0000
Message-ID: <241586.c1627371191@nixpkgs.nixlore.dev>
In-Reply-To: <241586@nixpkgs.nixlore.dev>
References: <241586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241586#issuecomment-1627371191
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested simple trashing, simple deja-dup backup & restore and geary mail receive.

- I never heard of [MS-RL license](https://gitlab.gnome.org/GNOME/msitools/-/commit/afe0fa7de3ab25ac02ab3ee9c2974bcd52c8329c) before, [thanks debian](https://salsa.debian.org/debian/msitools/-/commit/6343c4fc7c6927f80e673759cdde761001de5067) for telling me it is free :sweat_drops: 
- Specifically [checked](https://gitlab.gnome.org/World/deja-dup/-/commit/fe353abaa2dba79369c5510782e500b8e8adace6) duplicity [0.8.23](https://gitlab.com/duplicity/duplicity/-/tags) supports "incremental" as subcommand

I just called ofborg to build stuff and looks like there are some surprising failures :upside_down_face: 

- I can see [`umfpack_dl_solve`](https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v5.13.0/UMFPACK/Include/umfpack_solve.h#L23) in suitesparse 5.13.0 but not sure why darwin fails [on the change](https://gitlab.gnome.org/GNOME/gegl/-/commit/2348b571e4ec4c4549fa34906e3076dca6231d21)
- The flaky `test_headset_hotplug` upower [test failure](https://logs.ofborg.org/?key=nixos/nixpkgs.241586&attempt_id=b75b7646-ac56-4a28-9fde-e71ca1453795) is hopefully fixed in [this commit](https://gitlab.freedesktop.org/upower/upower/-/commit/f8fe036331cd9f59ab87aee839afc3893a7463a9) so we probably need 1.90.2
- Haven't looked at the lib2geom thing yet
