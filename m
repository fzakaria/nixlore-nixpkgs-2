From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Tue, 08 Jun 2021 19:12:01 +0000
Message-ID: <125934.c857028823@nixpkgs.nixlore.dev>
In-Reply-To: <125934@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#issuecomment-857028823
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a further look. 

I suspect the mime extension to be the source of the OOM. It seems like we lack some `MIME type -> extension` configuration at build time, forcing us to re-compile the library on runtime. The compilation then OOM the VM test.

```
pleroma # [   45.980735] pleroma[981]: 19:04:24.246 [error] The :mime library has been compiled with the following custom types:
pleroma # [   45.981778] pleroma[981]:     %{}
pleroma # [   45.982437] pleroma[981]: But it is being started with the following types:
pleroma # [   45.983391] pleroma[981]:     %{"application/activity+json" => ["activity+json"], "application/jrd+json" => ["jrd+json"], "application/ld+json" => ["activity+json"], "application/xml" => ["xml"], "application/xrd+xml" => ["xrd+xml"]}
pleroma # [   45.980735] pleroma[981]: 19:04:24.246 [error] The :mime library has been compiled with the following custom types:
pleroma # [   45.981778] pleroma[981]:     %{}
pleroma # [   45.982437] pleroma[981]: But it is being started with the following types:
pleroma # [   45.983391] pleroma[981]:     %{"application/activity+json" => ["activity+json"], "application/jrd+json" => ["jrd+json"], "application/ld+json" => ["activity+json"], "application/xml" => ["xml"], "application/xrd+xml" => ["xrd+xml"]}
pleroma # [   45.985446] pleroma[981]: We are going to dynamically recompile it during boot,
pleroma # [   45.987020] pleroma[981]: but please clean the :mime dependency to make sure it is recompiled:
pleroma # [   45.989796] pleroma[981]:     $ mix deps.clean mime --build
pleroma # [   45.990355] pleroma[981]: warning: redefining module MIME (current version loaded from /nix/store/64hv4rk1fzgiqahvdjxp1xinjh3y6vbp-pleroma-2.3.50/lib/mime-1.6.0/ebin/Elixir.MIME.beam)
pleroma # [   45.994093] pleroma[981]:   /build/hex-source-mime-1.6.0/lib/mime/application.ex:27
pleroma # [   48.835501] 1_dirty_cpu_sch invoked oom-killer: gfp_mask=0x100cca(GFP_HIGHUSER_MOVABLE), order=0, oom_score_adj=0
pleroma # [   48.836438] CPU: 0 PID: 1031 Comm: 1_dirty_cpu_sch Not tainted 5.10.40 #1-NixOS
pleroma # [   48.837077] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org 04/01/2014
pleroma # [   48.838084] Call Trace:

(...)
```

How could we add this `%{"application/activity+json" => ["activity+json"], "application/jrd+json" => ["jrd+json"], "application/ld+json" => ["activity+json"], "application/xml" => ["xml"], application/xrd+xml" => ["xrd+xml"]}` config to the mime package?
