From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: add version test
Date: Fri, 09 Sep 2022 21:21:49 +0000
Message-ID: <190532.c1242490740@nixpkgs.nixlore.dev>
In-Reply-To: <190532@nixpkgs.nixlore.dev>
References: <190532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190532#issuecomment-1242490740
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test actually fails, because the version format don't match.

```
[davidak@gaming:~/code/nixpkgs]$ nix build .#vapoursynth.tests.version --no-link --print-build-logs
warning: Git tree '/home/davidak/code/nixpkgs' is dirty
vapoursynth> Version string '59' not found!
vapoursynth> The output was:
vapoursynth> VapourSynth Video Processing Library
vapoursynth> Copyright (c) 2012-2022 Fredrik Mellbin
vapoursynth> Core R59
vapoursynth> API R4.0
vapoursynth> API R3.6
vapoursynth> Options: -
error: builder for '/nix/store/x8dngsnq6v6him83z8f574pprc6kwnbp-vapoursynth-59-test-version.drv' failed with exit code 1
```

I applied a workaround. A discussion about that is happening in the linked issue.
