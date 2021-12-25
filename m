From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: fix build against pyyaml-6.0
Date: Sat, 25 Dec 2021 12:16:07 +0000
Message-ID: <150902.c1001010462@nixpkgs.nixlore.dev>
In-Reply-To: <150902@nixpkgs.nixlore.dev>
References: <150902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150902#issuecomment-1001010462
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use https://sourceforge.net/u/craigandrews/lirc/ci/8fab503abb3fdababb1875fdc2373afe8534770e/tree/python-pkg/lirc/database.py?barediff=fc67ec65075bd9309ab78ea7ced98143e2bd7889 with `fetchpatch`?

I did not find a way to download the patch in text form from sourceforge. You link looks like a text file, but it's an HTML:
```html
    <div class="codehilite"><pre><span></span><span class="gd">--- a/python-pkg/lirc/database.py</span>
<span class="gi">+++ b/python-pkg/lirc/database.py</span>
<span class="gu">@@ -66,7 +66,7 @@</span>
     &#39;&#39;&#39;
 
     with open(os.path.join(configdir, &quot;kernel-drivers.yaml&quot;)) as f:
<span class="gd">-        cf = yaml.load(f.read())</span>
<span class="gi">+        cf = yaml.safe_load(f.read())</span>
     drivers = cf[&#39;drivers&#39;].copy()
...
```
From what I found at https://sourceforge.net/p/forge/feature-requests/614/ there is no mechanism to download commits as patches.
