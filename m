From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infer: Static Analysis suite by Facebook
Date: Fri, 03 Dec 2021 12:38:23 +0000
Message-ID: <148048.c985485971@nixpkgs.nixlore.dev>
In-Reply-To: <148048@nixpkgs.nixlore.dev>
References: <148048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148048#issuecomment-985485971
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if using a standard precompiled clang is going to work:
> Replace ./build-infer.sh java with ./build-infer.sh clang to build the C and Objective-C analyzer from source. Beware that this command may take a really long time because it will compile a custom version of clang. This custom version is used by Infer to parse C and Objective-C source code. [(INSTALL.md)](https://github.com/facebook/infer/blob/main/INSTALL.md)

Without having looked into what happens under the hood, it seems like infer expects the paths facebook-clang-plugins/clang/* to exist and contain the clang compilation inputs/outputs.
