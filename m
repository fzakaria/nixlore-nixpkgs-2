From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscriptenStdenv: document .emscriptencache
Date: Fri, 15 Jul 2022 06:56:26 +0000
Message-ID: <181363.rc921869466@nixpkgs.nixlore.dev>
In-Reply-To: <181363.patch.a87167798b02@nixpkgs.nixlore.dev>
References: <181363@nixpkgs.nixlore.dev> <181363.patch.a87167798b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181363#discussion_r921869466
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
> @@ -47,6 +47,7 @@ A special requirement of the `pkgs.buildEmscriptenPackage` is the `doCheck = tru
>  
>  * Use `export EMCC_DEBUG=2` from within a emscriptenPackage's `phase` to get more detailed debug output what is going wrong.
>  * ~/.emscripten cache is requiring us to set `HOME=$TMPDIR` in individual phases. This makes compilation slower but also makes it more deterministic.

```suggestion
* `HOME` and `EM_CACHE` are set in package derivations for phases that access the [Emscripten configuration and cache](https://emscripten.org/docs/tools_reference/emcc.html#emcc-config). This precludes reusing build artifacts across builds, but also makes compilation more deterministic.
  Overriding these phases requires to set those variables manually.
```
