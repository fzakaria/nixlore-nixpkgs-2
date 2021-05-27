From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediatomb: use ffmpeg instead of ffmpeg_3
Date: Thu, 27 May 2021 15:50:05 +0000
Message-ID: <123487.c849745008@nixpkgs.nixlore.dev>
In-Reply-To: <123487@nixpkgs.nixlore.dev>
References: <123487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123487#issuecomment-849745008
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda While mediatomb still compiles after changing from ffmpeg_3 to ffmpeg, tests now fail:
```console
$ nix build -f nixos/tests/mediatomb.nix                                                                                                                                               1 ↵
waiting for locks or build slots...
builder for '/nix/store/fvz5r24n5jal267g11hjf772dbv3w2fk-vm-test-run-mediatomb.drv' failed with exit code 1; last 10 log lines:
      exec(tests, globals())
    File "<string>", line 1, in <module>
    File "<string>", line 23, in <module>
    File "/nix/store/mi8ay9gb6kv346mk3sz4gwj6r2nkvbkl-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 466, in succeed
      raise Exception(
  Exception: command `curl --fail http://serverGerbera:49152/` failed (exit code 52)
  cleaning up
  killing client (pid 10)
  killing serverGerbera (pid 22)
  (0.00 seconds)
[283 built (1 failed), 276 copied (1190.4 MiB), 209.6 MiB DL]
error: build of '/nix/store/fvz5r24n5jal267g11hjf772dbv3w2fk-vm-test-run-mediatomb.drv' failed
```
As mediatomb hasn't been updated since 2014, I consider dropping it and aliasing both the package as well as the module to `gerbera`, continuation fork.
