From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gst-plugins-rs
Date: Mon, 29 May 2023 10:11:55 +0000
Message-ID: <234723.c1566900873@nixpkgs.nixlore.dev>
In-Reply-To: <234723@nixpkgs.nixlore.dev>
References: <234723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234723#issuecomment-1566900873
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this was the test failure on livesync on aarch64:

```
     Running tests/livesync.rs (build/target/aarch64-unknown-linux-gnu/debug/deps/livesync-335f59c0161e7d2b)

running 4 tests
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
test test_audio_nonsinglesegment ... ok
test test_audio_singlesegment ... ok
test test_video_singlesegment ... ok
test test_video_nonsinglesegment ... FAILED

failures:

---- test_video_nonsinglesegment stdout ----
thread 'test_video_nonsinglesegment' panicked at 'assertion failed: `(left == right)`
  left: `20`,
 right: `10`: Bad offset', utils/livesync/tests/livesync.rs:171:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

I'll follow-up with the gstreamer folks later and figure out what's going on with the livesync test (more uninitialized memory usage in `videotestsrc` like in `audiotestsrc` maybe 🤔)
