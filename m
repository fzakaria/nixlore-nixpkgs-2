From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Thu, 25 Mar 2021 15:56:56 +0000
Message-ID: <117512.c806995906@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-806995906
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python-igraph`'s tests fail with
> 
> ```
> Fatal error at src/core/error.c:252 : Corrupt finally stack: trying to pop 1 element(s) when only 0 left.
> ```

If you use python-igraph 0.9.0, but link to a different C/igraph than a matched one (the vendored one), then this will happen. It's because C/igraph 0.9.1 is less tolerant of internal errors than 0.9.0, and will now trigger a fatal error on this specific type of error. This bug is already fixed in python-igraph, and the fix will be in version 0.9.1, hopefully out next week.
