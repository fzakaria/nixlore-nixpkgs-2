From: "alex-tee" <alex-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.10.1
Date: Sat, 22 Oct 2022 08:21:20 +0000
Message-ID: <190730.c1287674805@nixpkgs.nixlore.dev>
In-Reply-To: <190730@nixpkgs.nixlore.dev>
References: <190730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190730#issuecomment-1287674805
X-GitHub-Login: alex-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zseri I added the following options

```meson
option (
  'fftw3_threads_separate',
  type: 'boolean',
  value: true,
  description: 'Whether to look for fftw3_threads pkgconfig files (or libs directly if not found) separate from the main fftw3 one.')

option (
  'fftw3_threads_separate_type',
  type: 'string',
  value: 'auto',
  description: 'Method to look for separate fftw3_threads. Either "library" or "dependency" or "auto".')

option (
  'fftw3f_separate',
  type: 'boolean',
  value: true,
  description: 'Whether to look for fftw3f separate of fftw3')
```

every distro packages fftw in various different ways so this makes my life easier than having to guess and do hacks in my meson.build. it's the packager's job now to specify these

zrythm just needs to call `fftw_make_planner_thread_safe()` and  `fftwf_make_planner_thread_safe()` but every distro packages fftw differently e.g. sometimes there are no pkgconfig files, sometimes the threads are part of the main pkgconfig and sometimes separate, sometimes the main library has a pkgconfig but the threads library doesn't, etc.
