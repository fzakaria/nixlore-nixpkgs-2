From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrapped babashka caused compatibility issues
Date: Wed, 02 Aug 2023 19:20:31 +0000
Message-ID: <246839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246839
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The latest PR on https://github.com/NixOS/nixpkgs/pull/241119 introduced babashka and babashka-unwrapped.

However it introduced rlwrap as default for babashka, this caused compatibility issues. 

Example:
```
> cat bb.edn 
{
 :tasks
 {clean (println "clean")
  haha  (println "haha")}
}
```

`bb tasks|bb -io '(->> *input* (drop 2) (map #(-> % (str/split #" ") first)))'`
Running with babashka-unwrapped/bin/bb
```
> bb tasks|bb -io '(->> *input* (drop 2) (map #(-> % (str/split #" ") first)))'
clean
haha

```
Note: one empty line

Running with babashka/bin/bb
```
> bb tasks|bb -io '(->> *input* (drop 2) (map #(-> % (str/split #" ") first)))'
clean
haha


```
Note: two empty lines

As discussed with Michiel Borkent, upstream assumed the bb is shipped without rlwrap, that's the only bb supported by upstream.

So, this case we cannot introduce the default bb with rlwrap, which will cause all kinds of weird bugs and compatibility issues aroud io if upstream and all other distributions assume bb is without rlwrap.

Propose:
1. Right now simply revert #241119 or remove rlwrap from #241119
2. I don't mind having a rlwrap version of bb, as long as the binary in bin called something else, maybe `/bin/bbb`. Since upstream hasn't standardized naming conventions like clj/clojure. But bottom line is, rlwrapped one's binary should NOT be bb!

cc @jlesquembre @thiagokokada @bennyandresen @borkdude

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246839
