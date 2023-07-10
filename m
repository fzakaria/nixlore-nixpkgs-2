From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitterentropy: 3.3.1 -> 3.4.1
Date: Mon, 10 Jul 2023 09:57:14 +0000
Message-ID: <241671.c1628624533@nixpkgs.nixlore.dev>
In-Reply-To: <241671@nixpkgs.nixlore.dev>
References: <241671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241671#issuecomment-1628624533
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag I also experienced a failing test on an older notebook. Increasing the timeout in rng-tools did the trick for me:

```diff
diff --git a/rngd.c b/rngd.c
index 38b81c6..a241dbf 100644
--- a/rngd.c
+++ b/rngd.c
@@ -232,7 +232,7 @@ static struct rng_option jitter_options[] = {
        [JITTER_OPT_TIMEOUT] = {
                .key = "timeout",
                .type = VAL_INT,
-               .int_val = 5,
+               .int_val = 10,
        },
        {
                .key = NULL,
```
Should I add a commit, which patches this in rng-tools?
