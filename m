From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 3.1.10 -> 3.1.14
Date: Wed, 22 Jun 2022 19:52:57 +0000
Message-ID: <178620.c1163539397@nixpkgs.nixlore.dev>
In-Reply-To: <178620@nixpkgs.nixlore.dev>
References: <178620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178620#issuecomment-1163539397
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump to 3.1.14 fails due to the following change from the [changelog](https://github.com/emscripten-core/emscripten/blob/main/ChangeLog.md#3114---06202022):
"Internally, the name of main function now gets mangled (by clang) in the same way as with other wasm targets. This means that within the wasm module the name of the main function can now be __main_argc_argv, but, since we still export this to JS as _main, this should not be a user-visible change."

Until this gets addressed, limiting the version bump to 3.1.13.
