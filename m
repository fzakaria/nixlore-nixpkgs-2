From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: remove setting of CMAKE_CXX_STANDARD flag
Date: Mon, 07 Jun 2021 18:20:43 +0000
Message-ID: <126105.c856159740@nixpkgs.nixlore.dev>
In-Reply-To: <126105@nixpkgs.nixlore.dev>
References: <126105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126105#issuecomment-856159740
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`or-tools` compiles itself with `-std=c++17`, and seems to require that the `abseil-cpp` it links to also be compiled with `-std=c++17`. If other consumers of `abseil-cpp` require it to be compiled a different/lower version of `-std=c++XX`, then I'm afraid that perhaps we simply need multiple versions of `abseil-cpp` in nixpkgs, no?

> Setting this flag effectively forces any dependents to use at least -std=c++17, which may not be possible or desirable.

Are you refering to some packages inside nixpkgs? If so, which ones (I'm sorry I must have broken them)?
