From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.23.4+k3s1 -> 1.23.5+k3s1
Date: Wed, 13 Apr 2022 06:08:16 +0000
Message-ID: <168390.r940451552@nixpkgs.nixlore.dev>
In-Reply-To: <168390@nixpkgs.nixlore.dev>
References: <168390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168390#pullrequestreview-940451552
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `substituteInPlace` approach there looks clean.

I was curious about the diff that broke us here since that file changes pretty infrequently; for anyone else curious:

```diff
 "${GO}" generate
 LDFLAGS="
-    -X github.com/rancher/k3s/pkg/version.Version=$VERSION
-    -X github.com/rancher/k3s/pkg/version.GitCommit=${COMMIT:0:8}
+    -X github.com/k3s-io/k3s/pkg/version.Version=$VERSION
+    -X github.com/k3s-io/k3s/pkg/version.GitCommit=${COMMIT:0:8}
```

That was in too close proximity to the patch, so that caused it to fail.

Anyway, LGTM, thanks!

Reviewed-by: euank <euank@users.noreply.github.com>
