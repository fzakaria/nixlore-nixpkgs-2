From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: update to 3.5.0
Date: Tue, 06 Oct 2020 12:04:44 +0000
Message-ID: <97497.c704222779@nixpkgs.nixlore.dev>
In-Reply-To: <97497@nixpkgs.nixlore.dev>
References: <97497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97497#issuecomment-704222779
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further complications include
- using bazel query in current updater setup hits the networking sandbox block (hacking it into fixed-output derivation helps, kind of)
- https://github.com/grpc/grpc/blob/v1.26.0/bazel/grpc_deps.bzl#L107 has funky non-signed/non-hashed dynamic archive (newer grpc versions provide a signed one, but bazel 3.5.1 is still on 1.26.0) can probably backport https://github.com/grpc/grpc/pull/21811 from 1.28.x
- grpc_extra_deps pulls in https://github.com/bazelbuild/bazel-skylib/archive/master.tar.gz via https://github.com/grpc/grpc/blob/v1.26.0/third_party/upb/bazel/workspace_deps.bzl#L23 where backporting maybe from https://github.com/grpc/grpc/commit/4df91612df87d4fc96e7cfa3203f4e08a7d13e1b of 1.31.x may help
- not 100% sure about git_repository deps
