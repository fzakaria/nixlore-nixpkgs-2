From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Thu, 21 Jan 2021 14:44:14 +0000
Message-ID: <106984.c764691560@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-764691560
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on linux, but my colleague using MacOS big sur got the following error when trying to build:
```In file included from
external/com_github_grpc_grpc/src/core/ext/xds/xds_api.h:30:
external/com_github_google_re2/re2/re2.h:973:8: error: thread-local
storage is not supported for the current target
extern thread_local const RE2* context;
       ^
```

Had a quick look around and found somebody suggesting to pass `-stdlib=libc++ -std=c++11` to `clang`, because "OS X's outdated libstdc++ doesn't support TLS (thread-local storage)" (https://stackoverflow.com/questions/23791060/c-thread-local-storage-clang-503-0-40-mac-osx#23850891).
