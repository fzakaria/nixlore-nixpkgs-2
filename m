From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Tue, 19 Oct 2021 18:52:44 +0000
Message-ID: <142218.c947013383@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-947013383
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, thanks for the work! I'm happy the function is getting some use :slightly_smiling_face: 

I merged it into the PRs branch, with just 1 change:
```diff
   preInstall = ''
-    gappsWrapperArgs+=(--run "cd $out/lib/btcpayserver")
+    makeWrapperArgs+=(--run "cd $out/lib/btcpayserver")
   '';
```
