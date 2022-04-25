From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing: enable powerpc64le
Date: Mon, 25 Apr 2022 05:46:48 +0000
Message-ID: <170191.rc857274485@nixpkgs.nixlore.dev>
In-Reply-To: <170191.patch.dbf7109d7e45@nixpkgs.nixlore.dev>
References: <170191@nixpkgs.nixlore.dev> <170191.patch.dbf7109d7e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170191#discussion_r857274485
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/enable-powerpc.patch b/pkgs/development/libraries/webrtc-audio-processing/enable-powerpc.patch
> @@ -0,0 +1,18 @@
> [...]
> + #define WEBRTC_ARCH_X86
> + #define WEBRTC_ARCH_32_BITS
> + #define WEBRTC_ARCH_LITTLE_ENDIAN
> ++#elif defined(__powerpc64__)
> ++#define WEBRTC_ARCH_64_BITS
> ++// TODO/FIXME: detect big-endian
> ++#define WEBRTC_ARCH_LITTLE_ENDIAN
> ++#elif defined(__powerpc__)

(Just from context) does this need  #define WEBRTC_ARCH_32_BITS too?
