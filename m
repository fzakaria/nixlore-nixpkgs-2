From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.insightface: init at 0.7.3
Date: Fri, 28 Jul 2023 19:14:52 +0000
Message-ID: <244655.c1656203577@nixpkgs.nixlore.dev>
In-Reply-To: <244655@nixpkgs.nixlore.dev>
References: <244655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244655#issuecomment-1656203577
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added small compatibility fix for mxnet (to support numpy >= 1.24), and addressed review comments.
The mxnet patch is not made against upstream and fetchpatched because the newest upstream version has already evolved to another incompatible version, so that patch wouldn't apply, and mxnet seems to be unmaintained.

> The CLI apparently expects the `onnxruntime` package. Maybe we can add `testers.testVersion` to run the CLI as a further test.

Good idea. I've now added this test but since there is no "--version" for insightface, I've set `version = "help"` to verify at least the help output.
