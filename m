From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2021.11.02 -> 2022.01.03
Date: Thu, 06 Jan 2022 23:24:24 +0000
Message-ID: <153770.c1007009253@nixpkgs.nixlore.dev>
In-Reply-To: <153770@nixpkgs.nixlore.dev>
References: <153770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153770#issuecomment-1007009253
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen I just remebered that flag will only work for api calls like `clojure-lsp clean-ns --dry`, not on editor, that is what the integration test is testing.
We can:
- Fix the classpath scan which would be the best option, but probably hard to support clojure dependency download (I never managed to achieve this successfully with clojure)
- Add a flag on clojure-lsp side to ignore those errors but I'd like to avoid this option as it doesn't makes sense for editor uses.
- Comment the tests on this derivation until we properly fix this but proceed with the bump?

B̶e̶s̶i̶d̶e̶s̶ ̶t̶h̶a̶t̶ ̶I̶'̶l̶l̶ ̶m̶a̶k̶e̶ ̶t̶h̶e̶ ̶c̶l̶a̶s̶s̶p̶a̶t̶h̶ ̶s̶c̶a̶n̶ ̶e̶r̶r̶o̶r̶ ̶p̶r̶i̶n̶t̶ ̶o̶n̶ ̶s̶t̶d̶e̶r̶r̶ ̶n̶o̶t̶ ̶s̶t̶d̶o̶u̶t̶ ̶(̶m̶a̶y̶b̶e̶ ̶t̶h̶i̶s̶ ̶w̶o̶u̶l̶d̶ ̶f̶i̶x̶ ̶a̶l̶l̶ ̶b̶u̶g̶s̶,̶ ̶n̶o̶t̶ ̶s̶u̶r̶e̶)̶
This is not the issue since it only affects API, not editor
