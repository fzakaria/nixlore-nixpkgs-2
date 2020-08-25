From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.15.2 -> 1.15.3
Date: Tue, 25 Aug 2020 05:58:29 +0000
Message-ID: <93177.c679789907@nixpkgs.nixlore.dev>
In-Reply-To: <93177@nixpkgs.nixlore.dev>
References: <93177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93177#issuecomment-679789907
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to fail with:
>
> ```
> tensorflow/python/lib/core/bfloat16.cc:607:25: note:   no known conversion for argument 2 from '<unresolved overloaded function type>' to 'PyUFuncGenericFunction' {aka 'void (*)(char**, const long int*, const long int*, void*)'}
> tensorflow/python/lib/core/bfloat16.cc:645:36: error: no match for call to '(tensorflow::{anonymous}::Initialize()::<lambda(const char*, PyUFuncGenericFunction, const std::array<int, 3>&)>) (const char [8], <unresolved overloaded function type>, const std>
>   645 |                       compare_types)) {
> ```
>
> With how often tensorflow_1 breaks. It's largely amazing to me that it ever builds.

Apparently, this is caused by an ABI change of numpy 1.19.0 - see https://github.com/tensorflow/tensorflow/issues/40688
