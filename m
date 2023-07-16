From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebpf-verifier: init at 2023-07-15
Date: Sun, 16 Jul 2023 13:34:01 +0000
Message-ID: <243651.rc1264685948@nixpkgs.nixlore.dev>
In-Reply-To: <243651.patch.94fbc5b695c5@nixpkgs.nixlore.dev>
References: <243651@nixpkgs.nixlore.dev> <243651.patch.94fbc5b695c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243651#discussion_r1264685948
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ebpf-verifier/remove-fetchcontent-usage.patch b/pkgs/tools/networking/ebpf-verifier/remove-fetchcontent-usage.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/CMakeLists.txt
> +@@ -6,8 +6,7 @@ project(ebpf_verifier)
> + include(FetchContent)
> + FetchContent_Declare(
> +   Catch2
> +-  GIT_REPOSITORY https://github.com/catchorg/Catch2.git
> +-  GIT_TAG        ac93f1943762f6fc92f0dc5bac0d720a33a27530
> ++  SOURCE_DIR @catch2_src@

`camelCase` is better than `snake_case`.

```suggestion
+  SOURCE_DIR @catch2Src@
```
