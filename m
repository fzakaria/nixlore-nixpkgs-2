From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.6.0
Date: Tue, 23 Mar 2021 04:53:41 +0000
Message-ID: <116697.c804615676@nixpkgs.nixlore.dev>
In-Reply-To: <116697@nixpkgs.nixlore.dev>
References: <116697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116697#issuecomment-804615676
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think it's okay to override that `n_succeeded > 1200` assertion, especially since it's [now a warning](https://github.com/JuliaLang/julia/blob/2b6c7549915a04cc25847e620784be3bb24da1b9/contrib/generate_precompile.jl#L393-L395).

```diff
diff --git a/contrib/generate_precompile.jl b/contrib/generate_precompile.jl
index 41e7c16..3224c93 100644
--- a/contrib/generate_precompile.jl
+++ b/contrib/generate_precompile.jl
@@ -322,7 +322,7 @@ function generate_precompile_statements()
     if have_repl
         # Seems like a reasonable number right now, adjust as needed
         # comment out if debugging script
-        @assert n_succeeded > 1200
+        @assert n_succeeded > 1100
     end

     tot_time = time_ns() - start_time
```

I feel like we're supposed to be using `USE_SYSTEM_NGHTTP2=1` and `USE_SYSTEM_CURL=1`, but I can't get those to work.
