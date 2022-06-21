From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Tue, 21 Jun 2022 16:47:20 +0000
Message-ID: <178441.c1162004940@nixpkgs.nixlore.dev>
In-Reply-To: <178441@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#issuecomment-1162004940
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they all just copy in package.json, its a simple wget or curl in the update script. Again I'll see if I can tweak yarn2nix to stop the IFD issues when I get some time

---

I made some changes https://github.com/NixOS/nixpkgs/commit/e243a8c9ec4043cb436ed2d570b6fb975cb9d47c

* adds prefixes to bins
* removes the need for libexec/xyz etc by just keeping the dist folder
  * before: `λ du -h -d 0 ./result/` -> `359M`
  * after: `λ du -h -d 0 ./result/` -> 664K
* seperate the frontend to its own input, this is important so people can fix it if it breaks like jellyfin and all other node stuff did recently https://github.com/NixOS/nixpkgs/issues/176288
* drop the extra static stuff, it seems to cause more issues than it solves, we don't need to exactly copy the upstream builds
  * LMK if this resolves the glibc musl stuff, not sure what the actual issue was in order to test it


server started and ui shows fine but that's all I did:

`WOODPECKER_GITHUB=true ./result/bin/woodpecker-server --server-host http://192.168.0.111`

![image](https://user-images.githubusercontent.com/9866621/174852029-6d6c7515-d832-4782-82ec-d373618ac563.png)
