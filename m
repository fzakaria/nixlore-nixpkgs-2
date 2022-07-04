From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Mon, 04 Jul 2022 11:49:36 +0000
Message-ID: <179817.c1173725548@nixpkgs.nixlore.dev>
In-Reply-To: <179817@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#issuecomment-1173725548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It crashes for me when I try to open a file:

```
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Error { domain: g-exec-error-quark, code: 8, message: "Failed to execute child process “ffprobe” (No such file or directory)" }', src/window.rs:615:14
```

You probably need to add ffmpeg to `PATH` using the wrapper:

https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gst-grl-plugins
