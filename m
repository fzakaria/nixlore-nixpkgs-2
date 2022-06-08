From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 19:22:32 +0000
Message-ID: <176152.c1150306722@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1150306722
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 @Mindavi how do you all feel about this?
```diff
@@ -76,20 +76,14 @@ if [[ "${NIX_ENFORCE_PURITY:-}" = 1 && -n "$NIX_STORE" ]]; then
     while (( "$n" < "$nParams" )); do
         p=${params[n]}
         p2=${params[n+1]:-} # handle `p` being last one
-        if [ "${p:0:3}" = -L/ ] && badPath "${p:2}"; then
-            skip "${p:2}"
-        elif [ "$p" = -L ] && badPath "$p2"; then
-            n+=1; skip "$p2"
-        elif [ "${p:0:3}" = -I/ ] && badPath "${p:2}"; then
-            skip "${p:2}"
-        elif [ "$p" = -I ] && badPath "$p2"; then
-            n+=1; skip "$p2"
-        elif [ "$p" = -isystem ] && badPath "$p2"; then
-            n+=1; skip "$p2"
-        else
-            rest+=("$p")
-        fi
         n+=1
+
+        case "$p" in
+            -L/* | -I/*) badPath "${p:2}" && skip "${p:2}" && continue ;;
+            -L | -I | -isystem) badPath "$p2" && skip "$p2" && continue ;;
+        esac
+
+        rest+=("$p")
     done
     # Old bash empty array hack
     params=(${rest+"${rest[@]}"})
```
I originally skipped over looking over this use of params because I didn't need to mess with it but when I went looking to make sure params will have -target to answer @Mindavi 's question I noticed that this too may look better as a case statement. Should I change this one too? Ohh I need to do the `n+=1` correctly before the `continue` (edited to add that in).

If so, and since I'd be doing a boy-scout-rule commit, I'd also be inclined to rename `rest` -> `kept` as that matches how its being used better. To me `rest` implies the rest of the params in `$params` but in reality its temporarily keeping track of the params that are being kept/pass on.
