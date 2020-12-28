From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Mon, 28 Dec 2020 22:50:37 +0000
Message-ID: <107836.rc549510409@nixpkgs.nixlore.dev>
In-Reply-To: <107836.rc549502594@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.rc549502594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r549510409
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/s2geometry/0001-Replace-uint64-with-uint64_t-since-nothing-defines-u.patch b/pkgs/development/libraries/s2geometry/0001-Replace-uint64-with-uint64_t-since-nothing-defines-u.patch
> @@ -0,0 +1,108 @@
> +From aeb66fbe4b1bb3d4a4eb2f706db732d2ddffaf1d Mon Sep 17 00:00:00 2001

No, I wrote it myself because it doesn't build without it (at least on aarch64), due to using `uint64`, which isn't part of the C++ standard and didn't appear to be defined anywhere. Bizarrely, they use `uint8_t`, `uint16_t`, and `uint32_t`, but `uint64` instead of `uint64_t`.

I think the `absl` subdirectory which contains the problematic code is a vendored copy of google's abseil cpp library, so it _might_ be possible to replace it with `abseil-cpp`, which is already packaged in nixpkgs, but I haven't studied it too closely yet, so I can't say for sure. Failing that, I will look into upstreaming the patch if possible.
