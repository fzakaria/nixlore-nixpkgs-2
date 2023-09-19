From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.tensorflow: 2.11.1 -> 2.13.0
Date: Tue, 19 Sep 2023 16:00:37 +0000
Message-ID: <254362.c1725948879@nixpkgs.nixlore.dev>
In-Reply-To: <254362@nixpkgs.nixlore.dev>
References: <254362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254362#issuecomment-1725948879
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @zeuner for your input ! I have submitted a PR to update flatbuffers. Maybe it will fix the compilation of TF when using the system flatbuffer. #255836

AFAIK, TF 2.13.0 actually uses an older version of `flatbuffers`: https://github.com/tensorflow/tensorflow/blob/v2.13.0/third_party/flatbuffers/workspace.bzl#L8 . Maybe it's possible to regenerate the schemas using a different version, though.

BTW, I got it working with system `abseil` and `protobuf` by now: https://github.com/NixOS/nixpkgs/pull/255998
