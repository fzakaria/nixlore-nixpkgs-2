From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slim libc on all platforms
Date: Mon, 10 May 2021 04:27:11 +0000
Message-ID: <122416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122416
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One issue with porting between Unix-like platforms is how batteries-included the libc is. Glibc has lots of other stuff like libiconv and perhaps libresolv. This means when making a build work on Linux it's easy to forget things that are provided separately on other platforms. Also, this means that the other platforms have some repeative logic "bulking up" their libc to narrow the gap.

## Potential solution

I think rather than bulking up other libcs, we should trim down glibc, and always provide those other libraries separately. There will be some pain as downstream packages adjust, especially for packages that already have conditional logic of their own for these sorts of things and conflate glibc with Linux. But once we get passed that things will be simpler, and we will have fewer portability regressions.

CC @NixOS/darwin-maintainers @NixOS/exotic-platform-maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122416
