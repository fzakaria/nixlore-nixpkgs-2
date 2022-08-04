From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Thu, 04 Aug 2022 21:10:28 +0000
Message-ID: <173108.c1205770969@nixpkgs.nixlore.dev>
In-Reply-To: <173108@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#issuecomment-1205770969
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looking at the logs there seem to be a huge number of rebuilds which I didn't encounter locally, and it failed building an unrelated package:

```
25/29 test-shortcut-theme               OK              0.24s
26/29 test-model-filter                 OK              0.08s
27/29 test-fuzzy-highlight              OK              0.05s
28/29 test-mutable-scoring              OK              0.05s
29/29 test-recursive-monitor            OK              0.15s

Summary of Failures:

24/29 test-suggestion-buffer    FAIL            0.27s   killed by signal 5 SIGTRAP


Ok:                 28  
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   

Full log written to /build/libdazzle-3.44.0/build/meson-logs/testlog.txt
TEST    vsynth2-huffyuvbgr24
TEST    vsynth2-huffyuvbgra
error: builder for '/nix/store/2kydag4y4j1qk1la663rdvsvg0jywiy9-libdazzle-3.44.0.drv' failed with exit code 1;
```
