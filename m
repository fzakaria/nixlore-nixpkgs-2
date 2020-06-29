From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.8-9300-341fdf7eb -> 0.0.10-10310-7df825855
Date: Mon, 29 Jun 2020 11:26:27 +0000
Message-ID: <90130.r439043617@nixpkgs.nixlore.dev>
In-Reply-To: <90130@nixpkgs.nixlore.dev>
References: <90130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90130#pullrequestreview-439043617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just tried compiling the package, but it throws an error about the 'RPCS3_GIT_FULL_BRANCH' variable not being set.
This can be fixed by adding it to preConfigure, like this:
```
   preConfigure = ''
     cat > ./rpcs3/git-version.h <<EOF
     #define RPCS3_GIT_VERSION "${gitVersion}"
     #define RPCS3_GIT_BRANCH "HEAD"
+    #define RPCS3_GIT_FULL_BRANCH "RPCS3/rpcs3/master"
     #define RPCS3_GIT_VERSION_NO_UPDATE 1
     EOF
   '';
```
Setting any other value for RPCS3_GIT_FULL_BRANCH makes it compile just fine, but it throws a warning about it being an unofficial build everytime it is started.
