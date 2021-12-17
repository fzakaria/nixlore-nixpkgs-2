From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts: Lint check-maintainer-github-handles.sh
Date: Fri, 17 Dec 2021 21:45:29 +0000
Message-ID: <147424.r835660341@nixpkgs.nixlore.dev>
In-Reply-To: <147424@nixpkgs.nixlore.dev>
References: <147424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147424#pullrequestreview-835660341
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

let it run for 11 minutes and no issues
had to do this though
```diff
diff --git a/maintainers/scripts/check-maintainer-github-handles.sh b/maintainers/scripts/check-maintainer-github-handles.sh
index a5555ca9e90..b7007ecc6a5 100755
--- a/maintainers/scripts/check-maintainer-github-handles.sh
+++ b/maintainers/scripts/check-maintainer-github-handles.sh
@@ -11,7 +11,7 @@ function checkCommits {
     local ret status tmp user
     user="$1"
     tmp=$(mktemp)
-    curl --silent -w "%{http_code}" \
+    curl --silent -u artturin:${GITHUB_TOKEN} -w "%{http_code}" \
          "https://github.com/NixOS/nixpkgs/commits?author=$user" \
          > "$tmp"
     # the last line of tmp contains the http status
@@ -42,7 +42,7 @@ export -f checkCommits
 function checkUser {
     local user="$1"
     local status=
-    status="$(curl --silent --head "https://github.com/${user}" | grep Status)"
+    status="$(curl --silent -u artturin:${GITHUB_TOKEN} --head "https://github.com/${user}" | grep Status)"
     # checks whether a user handle can be found on github
     if [[ "$status" =~ 404 ]]; then
         printf "%s\t\t\t\t%s\n" "$status" "$user"
```

the script has some pre-existing though such as not properly catching non-existant user handles

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
