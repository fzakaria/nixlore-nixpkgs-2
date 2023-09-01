From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Fri, 01 Sep 2023 14:17:50 +0000
Message-ID: <242359.c1702822269@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1702822269
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanrichter  I think I've got it working in Nixpkgs. Could you check the changes in my fork? I based those on this PR. See https://github.com/PJungkamp/nixpkgs/tree/onevpl

Feel free to pull those into your branch. I'm not quite settled on NixOS yet, so I won't fill myself in as a maintainer and thus won't create a PR myself.

Using `ffmpeg -init_hw_device qsv=qs -filter_hw_device qs` using `ffmpeg_6-full` from `nixpkgs-unstable` gives me this error:
```
[AVHWDeviceContext @ 0xa42cc0] Error initializing an MFX session: -3.
Device creation failed: -1313558101.
Failed to set value 'qsv=qs' for option 'init_hw_device': Unknown error occurred
```

But using `oneVPL-intel-gpu` with the changed `ffmpeg_6-full` from my branch the command above finishes successfully. 

Remember that `oneVPL` needs the `ONEVPL_SEARCH_PATH` environment variable pointing at `oneVPL-intel-gpu`'s `lib` folder. If not implementation for oneVPL is found this error is raised:
```
[AVHWDeviceContext @ 0x762cc0] Error creating a MFX session: -9.
Device creation failed: -1313558101.
Failed to set value 'qsv=qs' for option 'init_hw_device': Unknown error occurred
```

Building `ffmpeg_6-full` is a pain. There is a dependency from `ffmpeg_6-full` to `opencv` which in turn depends on `ffmpeg-full`. Which means that you have to rebuild several large projects to to test my `ffmpeg` update commit.
