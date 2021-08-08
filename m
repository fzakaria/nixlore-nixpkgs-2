From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vieb: use p7zip instead precompiled 7z binary
Date: Sun, 08 Aug 2021 15:38:53 +0000
Message-ID: <133151.c894815064@nixpkgs.nixlore.dev>
In-Reply-To: <133151@nixpkgs.nixlore.dev>
References: <133151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133151#issuecomment-894815064
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm worried it's fragile because it seems that I would need to accont for different archs/platforms, and I'm not sure how to test that. 

Using the autopatchelf script abstracts away from arch/platform-specific paths. What's the downside to this approach?

In any case, I tried your symlinking suggestion (something like `ln -s -f ${p7zip}/bin/7z $out/libexec/vieb/node_modules/7zip-bin/linux/x64/7za`) and the resulting 7z binary works fine (on linux/x64). But Vieb is still unable to install extensions (there's still something wrong with it that I need to fix).
