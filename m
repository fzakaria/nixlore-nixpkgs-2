From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: Fix: `resize2fs -M' can leave insufficient slack
Date: Mon, 07 Jun 2021 10:44:29 +0000
Message-ID: <125121.c855819167@nixpkgs.nixlore.dev>
In-Reply-To: <125121@nixpkgs.nixlore.dev>
References: <125121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125121#issuecomment-855819167
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @samueldr,

I had a closer look into this, based on the image on which we observed the issue. For some reason, `resize2fs` is quite happy to fully trim that specific filesystem.

One thing I had missed is that `resize2fs` **does**, in fact, truncate the container it operates on when the latter is an ordinary file—so there **can** be a significant difference in uncompressed image sizes after all:

|              | Before (resize) | After (no resize) | Delta     |
|--------------|-----------------|-------------------|-----------|
| Uncompressed | 592465920       | 778747904         | 186281984 |
| Compressed   | 165375164       | 165577174         | 202010    |

There isn't much of a difference in the size of the compressed output, so this shouldn't impact Hydra. It might occasionally cause an issue if somebody tries to dump the image on a small-ish SD card, however.

For the filesystem itself, we have:

|           | Before (resize) | After (no resize) | Delta  |
|-----------|-----------------|-------------------|--------|
| 1K-blocks | 552272          | 732132            | 179860 |
| Used      | 540444          | 540752            | 308    |
| Available | 0               | 138148            | 138148 |
| Use%      | 100%            | 80%               | -0.2   |

As with the `x86_64` experiment [in my earlier comment](https://github.com/NixOS/nixpkgs/pull/125121#issuecomment-851682086), the differences (even in the uncompressed form) are far less dramatic with `sd-image-aarch64`:

|              | Before (resize) | After (no resize) | Delta  |
|--------------|-----------------|-------------------|--------|
| Uncompressed | 2685890560      | 2685894656        | 4096   |
| Compressed   | 661521482       | 662132709         | 611227 |

|           | Before (resize) | After (no resize) | Delta |
|-----------|-----------------|-------------------|-------|
| 1K-blocks | 2507000         | 2507000           | 0     |
| Used      | 1949980         | 1949980           | 0     |
| Available | 409568          | 409568            | 0     |
| Use%      | 83%             | 83%               | 0\.   |

(I don't have a clear explanation for the difference in compressed image size despite the fact that `resize2fs` does not… resize; I'm guessing that it zeroes some areas.)

You wrote this:

> In practice we really need to take the time to do the unification work of all the various bespoke image building code into a common interface.

I agree, and minimizing the size of the filesystem (while explicitly reserving some slack, to avoid the issue fixed by this PR) should ideally be part of the checklist for such an effort. Do we have a document and/or ticket I should watch/contribute to?
