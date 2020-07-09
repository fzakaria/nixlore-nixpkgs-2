From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: fix created=now
Date: Thu, 09 Jul 2020 07:36:45 +0000
Message-ID: <92692.c655959091@nixpkgs.nixlore.dev>
In-Reply-To: <92692@nixpkgs.nixlore.dev>
References: <92692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92692#issuecomment-655959091
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that was a fun exercise. NixOS tests are quite nice, now that they are written in Python :)

Found another error with the test: the literal string "now" was inserted into the history of layers:
```
docker: must succeed: docker load --input='/nix/store/i9ih65478lvjjx5kwcfzjpirv2vcxrv2-unstable-layered-date.tar.gz'
docker # parsing time ""now"" as ""2006-01-02T15:04:05Z07:00"": cannot parse "now"" as "2006"
docker: output:
Test "Ensure Layered Docker images can use an unstable date" failed with error: "command `docker load --input='/nix/store/i9ih65478lvjjx5kwcfzjpirv2vcxrv2-unstable-layered-date.tar.gz'` failed (exit code 1)"
error:
Traceback (most recent call last):
  File "/nix/store/bsdhs1krl3xc7xni887r67dnq0078f2y-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 894, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 83, in <module>
  File "/nix/store/bsdhs1krl3xc7xni887r67dnq0078f2y-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 421, in succeed
    raise Exception(
Exception: command `docker load --input='/nix/store/i9ih65478lvjjx5kwcfzjpirv2vcxrv2-unstable-layered-date.tar.gz'` failed (exit code 1)
```
Also noticed that the `unstableDate` test was not testing the right image, correct that and verified that uncommenting `created="now"` in `unstableDate` now fails the test (as it should).
