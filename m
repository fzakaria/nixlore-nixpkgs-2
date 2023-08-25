From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: fix build
Date: Fri, 25 Aug 2023 06:22:46 +0000
Message-ID: <251132.c1692830099@nixpkgs.nixlore.dev>
In-Reply-To: <251132@nixpkgs.nixlore.dev>
References: <251132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251132#issuecomment-1692830099
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After that latest merge of staging-next, got it. I wasn't on the latest commit.

I've looked a bit at the build process of onnxruntime and it's intense.
They are on protobuf 21, and the compilation will fail trying any tricks to get a different version.
I'd love to be proven wrong here, but I'm guessing we have to wait until onnxruntime updates their dependencies.

I think we can merge the pybind11 addition in the meantime. It doesn't fix the build completely, but it will be required in the future no matter what.
