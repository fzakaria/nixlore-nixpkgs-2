From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-beta.4.12.5
Date: Thu, 07 Sep 2023 15:19:15 +0000
Message-ID: <253765.c1710342265@nixpkgs.nixlore.dev>
In-Reply-To: <253765@nixpkgs.nixlore.dev>
References: <253765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253765#issuecomment-1710342265
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated it to the previous release (1.0.0-beta.4.12.5). That's some months newer than what we have.

It does build, but when i start it, i get a lot of errors and a backtrace. I don't have Jack installed and also still run NixOS 22.11.4588.93fddcf640c.
I also have never used it, so i don't know what would be expected experience.

![Screenshot from 2023-09-07 16-47-47](https://github.com/NixOS/nixpkgs/assets/91113/3189ea01-03bf-4551-8931-3520aeeca4ec)
![Screenshot from 2023-09-07 16-47-52](https://github.com/NixOS/nixpkgs/assets/91113/28fdc13a-f3ed-4d71-b81a-9016f7f71ac4)
![Screenshot from 2023-09-07 17-15-12](https://github.com/NixOS/nixpkgs/assets/91113/17b9874c-7425-4ccc-b6a8-206839cde569)
![Screenshot from 2023-09-07 17-15-16](https://github.com/NixOS/nixpkgs/assets/91113/2e44ce4a-c0e5-4e8b-afe1-b440601d74a2)

![Screenshot from 2023-09-07 17-15-38](https://github.com/NixOS/nixpkgs/assets/91113/f56748bc-c41e-472c-ba58-616e6d77e9b3)

I also get a backtrace with pulseaudio backend and hit record.

```
zrythm-Message: 17:33:46.479: (segv_handler:146): Error: Segmentation fault - Backtrace:
../src/utils/backtrace.c (_backtrace_get:325)
../src/zrythm_app.c (segv_handler:139)
??? unknown
../src/gui/widgets/cpu.c (refresh_dsp_load:137)
??? g_timeout_dispatch
??? g_main_context_dispatch
??? g_main_context_iterate.constprop.0
??? g_main_context_iteration
??? g_application_run
../src/main.c (main:22)
??? __libc_start_call_main
??? __libc_start_main_alias_2
??? _start
??? unknown
```
Not sure if that's all my system or if this version is broken.

@Nyabinary can you test this update?
