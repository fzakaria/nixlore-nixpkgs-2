From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix.gc.automatic`: default to true
Date: Fri, 30 Apr 2021 07:54:27 +0000
Message-ID: <120759.c829915025@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759#issuecomment-829915025
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Garbage collecting is not totally consequence-free. Anyone who builds things ad-hoc from time to time has been bitten by garbage collection deleting something that they then want to use again. And having it be done automatically means that this will happen unpredictably, which makes it extra annoying. 

Moreover, garbage collection is most useful when it's combined with deleting generations, which the auto GC does not do. A clueless user will barely benefit from this unless they also manually delete generations... at which point they might as well also garbage collect!

> I assume most users want some kind of [automatic] GC.

Is this true? I don't think it obviously is, maybe we should ask people.
